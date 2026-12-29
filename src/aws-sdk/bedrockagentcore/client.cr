require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BedrockAgentCore
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("bedrock-agentcore", config, sdk_id: "Bedrock AgentCore")
    end

    private RETRYABLE_ERRORS_INVOKEWEBSEARCH           = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_GETAGENTCARD              = ::Set(::String){"RetryableConflictException"}
    private RETRYABLE_ERRORS_INVOKEAGENTRUNTIME        = ::Set(::String){"RetryableConflictException"}
    private RETRYABLE_ERRORS_INVOKEAGENTRUNTIMECOMMAND = ::Set(::String){"RetryableConflictException"}
    private RETRYABLE_ERRORS_STOPRUNTIMESESSION        = ::Set(::String){"RetryableConflictException"}
    private RETRYABLE_ERRORS_CREATEEVENT               = ::Set(::String){"RetryableConflictException"}
    # Confirms the user authentication session for obtaining OAuth2.0 tokens
    # for a resource.
    rest_operation complete_resource_token_auth, "CompleteResourceTokenAuth", ::AWS::BedrockAgentCore::CompleteResourceTokenAuthRequest, ::AWS::BedrockAgentCore::CompleteResourceTokenAuthResponse, "POST", "/identities/CompleteResourceTokenAuth",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Retrieves the API key associated with an API key credential provider.
    rest_operation get_resource_api_key, "GetResourceApiKey", ::AWS::BedrockAgentCore::GetResourceApiKeyRequest, ::AWS::BedrockAgentCore::GetResourceApiKeyResponse, "POST", "/identities/api-key",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns the OAuth 2.0 token of the provided resource.
    rest_operation get_resource_oauth2_token, "GetResourceOauth2Token", ::AWS::BedrockAgentCore::GetResourceOauth2TokenRequest, ::AWS::BedrockAgentCore::GetResourceOauth2TokenResponse, "POST", "/identities/oauth2/token",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Generates authentication tokens for payment providers that use
    # vendor-specific authentication mechanisms.
    rest_operation get_resource_payment_token, "GetResourcePaymentToken", ::AWS::BedrockAgentCore::GetResourcePaymentTokenRequest, ::AWS::BedrockAgentCore::GetResourcePaymentTokenResponse, "POST", "/identities/payment/token",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Obtains a workload access token for agentic workloads not acting on
    # behalf of a user.
    rest_operation get_workload_access_token, "GetWorkloadAccessToken", ::AWS::BedrockAgentCore::GetWorkloadAccessTokenRequest, ::AWS::BedrockAgentCore::GetWorkloadAccessTokenResponse, "POST", "/identities/GetWorkloadAccessToken",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Obtains a workload access token for agentic workloads acting on behalf
    # of a user, using a JWT token.
    rest_operation get_workload_access_token_for_jwt, "GetWorkloadAccessTokenForJWT", ::AWS::BedrockAgentCore::GetWorkloadAccessTokenForJWTRequest, ::AWS::BedrockAgentCore::GetWorkloadAccessTokenForJWTResponse, "POST", "/identities/GetWorkloadAccessTokenForJWT",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Obtains a workload access token for agentic workloads acting on behalf
    # of a user, using the user's ID.
    rest_operation get_workload_access_token_for_user_id, "GetWorkloadAccessTokenForUserId", ::AWS::BedrockAgentCore::GetWorkloadAccessTokenForUserIdRequest, ::AWS::BedrockAgentCore::GetWorkloadAccessTokenForUserIdResponse, "POST", "/identities/GetWorkloadAccessTokenForUserId",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Executes code within an active code interpreter session in Amazon
    # Bedrock AgentCore. This operation processes the provided code, runs it
    # in a secure environment, and returns the execution results including
    # output, errors, and generated visualizations.
    #
    # To execute code, you must specify the code interpreter identifier,
    # session ID, and the code to run in the arguments parameter. The
    # operation returns a stream containing the execution results, which can
    # include text output, error messages, and data visualizations.
    #
    # This operation is subject to request rate limiting based on your
    # account's service quotas.
    #
    # The following operations are related to `InvokeCodeInterpreter`:
    #
    # - [StartCodeInterpreterSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StartCodeInterpreterSession.html)
    # - [GetCodeInterpreterSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_GetCodeInterpreterSession.html)
    def invoke_code_interpreter(input : InvokeCodeInterpreterRequest, &__user_block : ::AWS::BedrockAgentCore::InvokeCodeInterpreterResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/code-interpreters/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.code_interpreter_identifier, "InvokeCodeInterpreterRequest", "code_interpreter_identifier"))), "/tools/invoke"}.join("")
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "InvokeCodeInterpreter", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true, event_stream: true), endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "result"
              ::AWS::BedrockAgentCore::CodeInterpreterStreamOutput::Variants::Result.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentCore::CodeInterpreterStreamOutput::Type?)
            else ::AWS::BedrockAgentCore::CodeInterpreterStreamOutput::Unknown.new.as(::AWS::BedrockAgentCore::CodeInterpreterStreamOutput::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "accessDeniedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::AccessDeniedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "conflictException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::ConflictException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "resourceNotFoundException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::ResourceNotFoundException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "serviceQuotaExceededException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::ServiceQuotaExceededException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockAgentCore::CodeInterpreterStreamOutput::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockAgentCore::InvokeCodeInterpreterResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictException"             then raise ConflictException.from_response(__response, __err_body)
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

    define_kwargs_overload_with_block(:invoke_code_interpreter, ::AWS::BedrockAgentCore::InvokeCodeInterpreterRequest, ::AWS::BedrockAgentCore::InvokeCodeInterpreterResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_code_interpreter_request_parts(input : InvokeCodeInterpreterRequest) : ::AWS::PreparedRequest(::AWS::BedrockAgentCore::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/code-interpreters/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.code_interpreter_identifier, "InvokeCodeInterpreterRequest", "code_interpreter_identifier"))), "/tools/invoke"}.join("")
      ::AWS::PreparedRequest(::AWS::BedrockAgentCore::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeCodeInterpreter",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Operation to invoke a Harness.
    def invoke_harness(input : InvokeHarnessRequest, &__user_block : ::AWS::BedrockAgentCore::InvokeHarnessResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/harnesses/invoke"
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "InvokeHarness", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true), endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "messageStart"
              ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Variants::MessageStart.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type?)
            when "contentBlockStart"
              ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Variants::ContentBlockStart.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type?)
            when "contentBlockDelta"
              ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Variants::ContentBlockDelta.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type?)
            when "contentBlockStop"
              ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Variants::ContentBlockStop.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type?)
            when "messageStop"
              ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Variants::MessageStop.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type?)
            when "metadata"
              ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Variants::Metadata.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type?)
            when "hookEvent"
              ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Variants::HookEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type?)
            else ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Unknown.new.as(::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "runtimeClientError"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::RuntimeClientError.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockAgentCore::InvokeHarnessResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "RuntimeClientError"            then raise RuntimeClientError.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_harness, ::AWS::BedrockAgentCore::InvokeHarnessRequest, ::AWS::BedrockAgentCore::InvokeHarnessResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_harness_request_parts(input : InvokeHarnessRequest) : ::AWS::PreparedRequest(::AWS::BedrockAgentCore::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/harnesses/invoke"
      ::AWS::PreparedRequest(::AWS::BedrockAgentCore::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeHarness",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Searches the web and returns a ranked list of results. Each result
    # includes a text extract from the page.
    #
    # You can filter the results by domain and by publication date.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:InvokeWebSearch` permission on the resource
    # `arn:${Partition}:bedrock-agentcore:${Region}:aws:tool/web-search.v1`.
    rest_operation invoke_web_search, "InvokeWebSearch", ::AWS::BedrockAgentCore::InvokeWebSearchRequest, ::AWS::BedrockAgentCore::InvokeWebSearchResponse, "POST", "/web-search/{webSearchId}/invoke", path_shape: "InvokeWebSearchInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_INVOKEWEBSEARCH}

    # Retrieves the A2A agent card associated with an AgentCore Runtime
    # agent.
    rest_operation get_agent_card, "GetAgentCard", ::AWS::BedrockAgentCore::GetAgentCardRequest, ::AWS::BedrockAgentCore::GetAgentCardResponse, "GET", "/runtimes/{agentRuntimeArn}/invocations/.well-known/agent-card.json", path_shape: "GetAgentCardRequest", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, RetryableConflictException, RuntimeClientError, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAGENTCARD},
      idempotency_token: true

    # Sends a request to an agent or tool hosted in an Amazon Bedrock
    # AgentCore Runtime and receives responses in real-time.
    #
    # To invoke an agent, you can specify either the AgentCore Runtime ARN
    # or the agent ID with an account ID, and provide a payload containing
    # your request. When you use the agent ID instead of the full ARN, you
    # don't need to URL-encode the identifier. You can optionally specify a
    # qualifier to target a specific endpoint of the agent.
    #
    # This operation supports streaming responses, allowing you to receive
    # partial responses as they become available. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully when processing large responses.
    #
    # For example code, see [Invoke an AgentCore Runtime
    # agent](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/runtime-invoke-agent.html).
    #
    # If you're integrating your agent with OAuth, you can't use the Amazon
    # Web Services SDK to call `InvokeAgentRuntime`. Instead, make a HTTPS
    # request to `InvokeAgentRuntime`. For an example, see [Authenticate and
    # authorize with Inbound Auth and Outbound
    # Auth](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/runtime-oauth.html).
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:InvokeAgentRuntime` permission. If you are making a
    # call to `InvokeAgentRuntime` on behalf of a user ID with the
    # `X-Amzn-Bedrock-AgentCore-Runtime-User-Id` header, You require
    # permissions to both actions (`bedrock-agentcore:InvokeAgentRuntime`
    # and `bedrock-agentcore:InvokeAgentRuntimeForUser`).
    def invoke_agent_runtime(input : InvokeAgentRuntimeRequest, &__user_block : InvokeAgentRuntimeResponse ->) : Nil
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = {"/runtimes/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_runtime_arn, "InvokeAgentRuntimeRequest", "agent_runtime_arn"))), "/invocations"}.join("")
      headers = input.make_headers
      body = input.payload
      stream_exec("POST", path, "InvokeAgentRuntime", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_INVOKEAGENTRUNTIME), endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(InvokeAgentRuntimeResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "RetryableConflictException"    then raise RetryableConflictException.from_response(__response, __err_body)
          when "RuntimeClientError"            then raise RuntimeClientError.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_agent_runtime, ::AWS::BedrockAgentCore::InvokeAgentRuntimeRequest, ::AWS::BedrockAgentCore::InvokeAgentRuntimeResponse)

    def invoke_agent_runtime(input : InvokeAgentRuntimeRequest) : InvokeAgentRuntimeResponse
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = {"/runtimes/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_runtime_arn, "InvokeAgentRuntimeRequest", "agent_runtime_arn"))), "/invocations"}.join("")
      headers = input.make_headers
      body = input.payload
      __captured : InvokeAgentRuntimeResponse? = nil
      stream_exec("POST", path, "InvokeAgentRuntime", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_INVOKEAGENTRUNTIME), endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = InvokeAgentRuntimeResponse.from_streaming_response(__response)
          if __body = __resp.response
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.response = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "RetryableConflictException"    then raise RetryableConflictException.from_response(__response, __err_body)
          when "RuntimeClientError"            then raise RuntimeClientError.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:invoke_agent_runtime, ::AWS::BedrockAgentCore::InvokeAgentRuntimeRequest, ::AWS::BedrockAgentCore::InvokeAgentRuntimeResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_agent_runtime_request_parts(input : InvokeAgentRuntimeRequest) : ::AWS::PreparedRequest(::AWS::BedrockAgentCore::Client::EndpointParams)
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = {"/runtimes/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_runtime_arn, "InvokeAgentRuntimeRequest", "agent_runtime_arn"))), "/invocations"}.join("")
      ::AWS::PreparedRequest(::AWS::BedrockAgentCore::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeAgentRuntime",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new,
        body: input.payload,
        content_type: "application/octet-stream",
      )
    end

    # Executes a command in a runtime session container and streams the
    # output back to the caller. This operation allows you to run shell
    # commands within the agent runtime environment and receive real-time
    # streaming responses including standard output and standard error.
    #
    # To invoke a command, you must specify the agent runtime ARN and a
    # runtime session ID. The command execution supports streaming
    # responses, allowing you to receive output as it becomes available
    # through `contentStart`, `contentDelta`, and `contentStop` events.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:InvokeAgentRuntimeCommand` permission.
    def invoke_agent_runtime_command(input : InvokeAgentRuntimeCommandRequest, &__user_block : ::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandResponse ->) : Nil
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = {"/runtimes/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_runtime_arn, "InvokeAgentRuntimeCommandRequest", "agent_runtime_arn"))), "/commands"}.join("")
      headers = input.make_headers
      body = (input.body.try(&.to_json) || "{}")
      stream_exec("POST", path, "InvokeAgentRuntimeCommand", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true, event_stream: true, retryable_error_codes: RETRYABLE_ERRORS_INVOKEAGENTRUNTIMECOMMAND), endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "chunk"
              ::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput::Variants::Chunk.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput::Type?)
            else ::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput::Unknown.new.as(::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "accessDeniedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::AccessDeniedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "resourceNotFoundException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::ResourceNotFoundException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "serviceQuotaExceededException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::ServiceQuotaExceededException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "runtimeClientError"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentCore::RuntimeClientError.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "RetryableConflictException"    then raise RetryableConflictException.from_response(__response, __err_body)
          when "RuntimeClientError"            then raise RuntimeClientError.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_agent_runtime_command, ::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandRequest, ::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_agent_runtime_command_request_parts(input : InvokeAgentRuntimeCommandRequest) : ::AWS::PreparedRequest(::AWS::BedrockAgentCore::Client::EndpointParams)
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = {"/runtimes/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_runtime_arn, "InvokeAgentRuntimeCommandRequest", "agent_runtime_arn"))), "/commands"}.join("")
      ::AWS::PreparedRequest(::AWS::BedrockAgentCore::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeAgentRuntimeCommand",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockAgentCore::Client::EndpointParams.new,
        body: (input.body.try(&.to_json) || "{}"),
        content_type: "application/json",
      )
    end

    # Stops a session that is running in an running AgentCore Runtime agent.
    rest_operation stop_runtime_session, "StopRuntimeSession", ::AWS::BedrockAgentCore::StopRuntimeSessionRequest, ::AWS::BedrockAgentCore::StopRuntimeSessionResponse, "POST", "/runtimes/{agentRuntimeArn}/stopruntimesession", path_shape: "StopRuntimeSessionRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, RetryableConflictException, RuntimeClientError, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPRUNTIMESESSION},
      idempotency_token: true

    # Saves the current state of a browser session as a reusable profile in
    # Amazon Bedrock AgentCore. A browser profile captures persistent
    # browser data such as cookies and local storage from an active session,
    # enabling you to reuse this data in future browser sessions.
    #
    # To save a browser session profile, you must specify the profile
    # identifier, browser identifier, and session ID. The session must be
    # active when saving the profile. Once saved, the profile can be used
    # with the `StartBrowserSession` operation to initialize new sessions
    # with the stored browser state.
    #
    # Browser profiles are useful for scenarios that require persistent
    # authentication, maintaining user preferences across sessions, or
    # continuing tasks that depend on previously stored browser data.
    #
    # The following operations are related to `SaveBrowserSessionProfile`:
    #
    # - [StartBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StartBrowserSession.html)
    # - [GetBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_GetBrowserSession.html)
    rest_operation save_browser_session_profile, "SaveBrowserSessionProfile", ::AWS::BedrockAgentCore::SaveBrowserSessionProfileRequest, ::AWS::BedrockAgentCore::SaveBrowserSessionProfileResponse, "PUT", "/browser-profiles/{profileIdentifier}/save", path_shape: "SaveBrowserSessionProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves detailed information about a specific browser session in
    # Amazon Bedrock AgentCore. This operation returns the session's
    # configuration, current status, associated streams, and metadata.
    #
    # To get a browser session, you must specify both the browser identifier
    # and the session ID. The response includes information about the
    # session's viewport configuration, timeout settings, and stream
    # endpoints.
    #
    # The following operations are related to `GetBrowserSession`:
    #
    # - [StartBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StartBrowserSession.html)
    # - [ListBrowserSessions](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_ListBrowserSessions.html)
    # - [StopBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StopBrowserSession.html)
    rest_operation get_browser_session, "GetBrowserSession", ::AWS::BedrockAgentCore::GetBrowserSessionRequest, ::AWS::BedrockAgentCore::GetBrowserSessionResponse, "GET", "/browsers/{browserIdentifier}/sessions/get", path_shape: "GetBrowserSessionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Invokes an operating system-level action on a browser session in
    # Amazon Bedrock AgentCore. This operation provides direct OS-level
    # control over browser sessions, enabling mouse actions, keyboard input,
    # and screenshots that the WebSocket-based Chrome DevTools Protocol
    # (CDP) cannot handle — such as interacting with print dialogs,
    # context menus, and JavaScript alerts.
    #
    # You send a request with exactly one action in the `BrowserAction`
    # union, and receive a corresponding result in the `BrowserActionResult`
    # union.
    #
    # The following operations are related to `InvokeBrowser`:
    #
    # - [StartBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StartBrowserSession.html)
    # - [GetBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_GetBrowserSession.html)
    # - [StopBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StopBrowserSession.html)
    rest_operation invoke_browser, "InvokeBrowser", ::AWS::BedrockAgentCore::InvokeBrowserRequest, ::AWS::BedrockAgentCore::InvokeBrowserResponse, "POST", "/browsers/{browserIdentifier}/sessions/invoke", path_shape: "InvokeBrowserRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a list of browser sessions in Amazon Bedrock AgentCore that
    # match the specified criteria. This operation returns summary
    # information about each session, including identifiers, status, and
    # timestamps.
    #
    # You can filter the results by browser identifier and session status.
    # The operation supports pagination to handle large result sets
    # efficiently.
    #
    # We recommend using pagination to ensure that the operation returns
    # quickly and successfully when retrieving large numbers of sessions.
    #
    # The following operations are related to `ListBrowserSessions`:
    #
    # - [StartBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StartBrowserSession.html)
    # - [GetBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_GetBrowserSession.html)
    rest_operation list_browser_sessions, "ListBrowserSessions", ::AWS::BedrockAgentCore::ListBrowserSessionsRequest, ::AWS::BedrockAgentCore::ListBrowserSessionsResponse, "POST", "/browsers/{browserIdentifier}/sessions/list", path_shape: "ListBrowserSessionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates and initializes a browser session in Amazon Bedrock AgentCore.
    # The session enables agents to navigate and interact with web content,
    # extract information from websites, and perform web-based tasks as part
    # of their response generation.
    #
    # To create a session, you must specify a browser identifier and a name.
    # You can also configure the viewport dimensions to control the visible
    # area of web content. The session remains active until it times out or
    # you explicitly stop it using the `StopBrowserSession` operation.
    #
    # The following operations are related to `StartBrowserSession`:
    #
    # - [GetBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_GetBrowserSession.html)
    # - [UpdateBrowserStream](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_UpdateBrowserStream.html)
    # - [SaveBrowserSessionProfile](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_SaveBrowserSessionProfile.html)
    # - [StopBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StopBrowserSession.html)
    # - [InvokeBrowser](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_InvokeBrowser.html)
    rest_operation start_browser_session, "StartBrowserSession", ::AWS::BedrockAgentCore::StartBrowserSessionRequest, ::AWS::BedrockAgentCore::StartBrowserSessionResponse, "PUT", "/browsers/{browserIdentifier}/sessions/start", path_shape: "StartBrowserSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Terminates an active browser session in Amazon Bedrock AgentCore. This
    # operation stops the session, releases associated resources, and makes
    # the session unavailable for further use.
    #
    # To stop a browser session, you must specify both the browser
    # identifier and the session ID. Once stopped, a session cannot be
    # restarted; you must create a new session using `StartBrowserSession`.
    #
    # The following operations are related to `StopBrowserSession`:
    #
    # - [StartBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StartBrowserSession.html)
    # - [GetBrowserSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_GetBrowserSession.html)
    rest_operation stop_browser_session, "StopBrowserSession", ::AWS::BedrockAgentCore::StopBrowserSessionRequest, ::AWS::BedrockAgentCore::StopBrowserSessionResponse, "PUT", "/browsers/{browserIdentifier}/sessions/stop", path_shape: "StopBrowserSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates a browser stream. To use this operation, you must have
    # permissions to perform the bedrock:UpdateBrowserStream action.
    rest_operation update_browser_stream, "UpdateBrowserStream", ::AWS::BedrockAgentCore::UpdateBrowserStreamRequest, ::AWS::BedrockAgentCore::UpdateBrowserStreamResponse, "PUT", "/browsers/{browserIdentifier}/sessions/streams/update", path_shape: "UpdateBrowserStreamRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a session associated with a capacity provider in Amazon
    # Bedrock AgentCore and makes the session unavailable for further use.
    # To delete a capacity provider session, specify both the capacity
    # provider identifier and the session ID. After you delete a session,
    # you cannot restart it.
    rest_operation delete_capacity_provider_session, "DeleteCapacityProviderSession", ::AWS::BedrockAgentCore::DeleteCapacityProviderSessionRequest, ::AWS::BedrockAgentCore::DeleteCapacityProviderSessionResponse, "DELETE", "/capacity-providers/{capacityProviderId}/sessions/{sessionId}", path_shape: "DeleteCapacityProviderSessionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves detailed information about a specific code interpreter
    # session in Amazon Bedrock AgentCore. This operation returns the
    # session's configuration, current status, and metadata.
    #
    # To get a code interpreter session, you must specify both the code
    # interpreter identifier and the session ID. The response includes
    # information about the session's timeout settings and current status.
    #
    # The following operations are related to `GetCodeInterpreterSession`:
    #
    # - [StartCodeInterpreterSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StartCodeInterpreterSession.html)
    # - [ListCodeInterpreterSessions](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_ListCodeInterpreterSessions.html)
    # - [StopCodeInterpreterSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StopCodeInterpreterSession.html)
    rest_operation get_code_interpreter_session, "GetCodeInterpreterSession", ::AWS::BedrockAgentCore::GetCodeInterpreterSessionRequest, ::AWS::BedrockAgentCore::GetCodeInterpreterSessionResponse, "GET", "/code-interpreters/{codeInterpreterIdentifier}/sessions/get", path_shape: "GetCodeInterpreterSessionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of code interpreter sessions in Amazon Bedrock
    # AgentCore that match the specified criteria. This operation returns
    # summary information about each session, including identifiers, status,
    # and timestamps.
    #
    # You can filter the results by code interpreter identifier and session
    # status. The operation supports pagination to handle large result sets
    # efficiently.
    #
    # We recommend using pagination to ensure that the operation returns
    # quickly and successfully when retrieving large numbers of sessions.
    #
    # The following operations are related to `ListCodeInterpreterSessions`:
    #
    # - [StartCodeInterpreterSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StartCodeInterpreterSession.html)
    # - [GetCodeInterpreterSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_GetCodeInterpreterSession.html)
    rest_operation list_code_interpreter_sessions, "ListCodeInterpreterSessions", ::AWS::BedrockAgentCore::ListCodeInterpreterSessionsRequest, ::AWS::BedrockAgentCore::ListCodeInterpreterSessionsResponse, "POST", "/code-interpreters/{codeInterpreterIdentifier}/sessions/list", path_shape: "ListCodeInterpreterSessionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates and initializes a code interpreter session in Amazon Bedrock
    # AgentCore. The session enables agents to execute code as part of their
    # response generation, supporting programming languages such as Python
    # for data analysis, visualization, and computation tasks.
    #
    # To create a session, you must specify a code interpreter identifier
    # and a name. The session remains active until it times out or you
    # explicitly stop it using the `StopCodeInterpreterSession` operation.
    #
    # The following operations are related to `StartCodeInterpreterSession`:
    #
    # - [InvokeCodeInterpreter](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_InvokeCodeInterpreter.html)
    # - [GetCodeInterpreterSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_GetCodeInterpreterSession.html)
    # - [StopCodeInterpreterSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StopCodeInterpreterSession.html)
    rest_operation start_code_interpreter_session, "StartCodeInterpreterSession", ::AWS::BedrockAgentCore::StartCodeInterpreterSessionRequest, ::AWS::BedrockAgentCore::StartCodeInterpreterSessionResponse, "PUT", "/code-interpreters/{codeInterpreterIdentifier}/sessions/start", path_shape: "StartCodeInterpreterSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Terminates an active code interpreter session in Amazon Bedrock
    # AgentCore. This operation stops the session, releases associated
    # resources, and makes the session unavailable for further use.
    #
    # To stop a code interpreter session, you must specify both the code
    # interpreter identifier and the session ID. Once stopped, a session
    # cannot be restarted; you must create a new session using
    # `StartCodeInterpreterSession`.
    #
    # The following operations are related to `StopCodeInterpreterSession`:
    #
    # - [StartCodeInterpreterSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_StartCodeInterpreterSession.html)
    # - [GetCodeInterpreterSession](https://docs.aws.amazon.com/bedrock-agentcore/latest/APIReference/API_GetCodeInterpreterSession.html)
    rest_operation stop_code_interpreter_session, "StopCodeInterpreterSession", ::AWS::BedrockAgentCore::StopCodeInterpreterSessionRequest, ::AWS::BedrockAgentCore::StopCodeInterpreterSessionResponse, "PUT", "/code-interpreters/{codeInterpreterIdentifier}/sessions/stop", path_shape: "StopCodeInterpreterSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an A/B test for comparing agent configurations. A/B tests
    # split traffic between a control variant and a treatment variant
    # through a gateway, then evaluate performance using online evaluation
    # configurations to determine which variant performs better.
    rest_operation create_ab_test, "CreateABTest", ::AWS::BedrockAgentCore::CreateABTestRequest, ::AWS::BedrockAgentCore::CreateABTestResponse, "POST", "/ab-tests",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      idempotency_token: true

    # Deletes an A/B test and its associated gateway rules.
    rest_operation delete_ab_test, "DeleteABTest", ::AWS::BedrockAgentCore::DeleteABTestRequest, ::AWS::BedrockAgentCore::DeleteABTestResponse, "DELETE", "/ab-tests/{abTestId}", path_shape: "DeleteABTestRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Deletes a batch evaluation and its associated results.
    rest_operation delete_batch_evaluation, "DeleteBatchEvaluation", ::AWS::BedrockAgentCore::DeleteBatchEvaluationRequest, ::AWS::BedrockAgentCore::DeleteBatchEvaluationResponse, "DELETE", "/evaluations/batch-evaluate/{batchEvaluationId}", path_shape: "DeleteBatchEvaluationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Deletes the record of a dataset generation. The examples the
    # generation added stay in the dataset's draft. To remove them, find
    # them with the `generationIds` filter of `ListDatasetExamples`, then
    # call `DeleteDatasetExamples`.
    rest_operation delete_dataset_generation, "DeleteDatasetGeneration", ::AWS::BedrockAgentCore::DeleteDatasetGenerationRequest, ::AWS::BedrockAgentCore::DeleteDatasetGenerationResponse, "DELETE", "/datasets/{datasetId}/generations/{generationId}", path_shape: "DeleteDatasetGenerationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Deletes a recommendation and its associated results.
    rest_operation delete_recommendation, "DeleteRecommendation", ::AWS::BedrockAgentCore::DeleteRecommendationRequest, ::AWS::BedrockAgentCore::DeleteRecommendationResponse, "DELETE", "/recommendations/{recommendationId}", path_shape: "DeleteRecommendationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Performs on-demand evaluation of agent traces using a specified
    # evaluator. This synchronous API accepts traces in OpenTelemetry format
    # and returns immediate scoring results with detailed explanations.
    rest_operation evaluate, "Evaluate", ::AWS::BedrockAgentCore::EvaluateRequest, ::AWS::BedrockAgentCore::EvaluateResponse, "POST", "/evaluations/evaluate/{evaluatorId}", path_shape: "EvaluateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DuplicateIdException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves detailed information about an A/B test, including its
    # configuration, status, and statistical results.
    rest_operation get_ab_test, "GetABTest", ::AWS::BedrockAgentCore::GetABTestRequest, ::AWS::BedrockAgentCore::GetABTestResponse, "GET", "/ab-tests/{abTestId}", path_shape: "GetABTestRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Amazon Bedrock AgentCore Agent Insights identifies patterns detected
    # across your agent sessions. Use Agent Insights to identify recurring
    # issues and prioritize fixes.
    #
    # Retrieves detailed information about an Amazon Bedrock AgentCore Agent
    # Insight, including its archive status, affected sessions, and, when
    # applicable, the batch evaluation that produced it.
    rest_operation get_agent_insight, "GetAgentInsight", ::AWS::BedrockAgentCore::GetAgentInsightRequest, ::AWS::BedrockAgentCore::GetAgentInsightResponse, "GET", "/agentinsights/{agentInsightId}", path_shape: "GetAgentInsightRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves detailed information about a batch evaluation, including its
    # status, configuration, results, and any error details.
    rest_operation get_batch_evaluation, "GetBatchEvaluation", ::AWS::BedrockAgentCore::GetBatchEvaluationRequest, ::AWS::BedrockAgentCore::GetBatchEvaluationResponse, "GET", "/evaluations/batch-evaluate/{batchEvaluationId}", path_shape: "GetBatchEvaluationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets a dataset generation, including its status, the request it was
    # started with, its progress counts, its redaction summary and its
    # errors. Call this operation to track a generation that you started
    # with `StartDatasetGeneration`.
    rest_operation get_dataset_generation, "GetDatasetGeneration", ::AWS::BedrockAgentCore::GetDatasetGenerationRequest, ::AWS::BedrockAgentCore::GetDatasetGenerationResponse, "GET", "/datasets/{datasetId}/generations/{generationId}", path_shape: "GetDatasetGenerationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Retrieves detailed information about a recommendation, including its
    # configuration, status, and results.
    rest_operation get_recommendation, "GetRecommendation", ::AWS::BedrockAgentCore::GetRecommendationRequest, ::AWS::BedrockAgentCore::GetRecommendationResponse, "GET", "/recommendations/{recommendationId}", path_shape: "GetRecommendationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all A/B tests in the account.
    rest_operation list_ab_tests, "ListABTests", ::AWS::BedrockAgentCore::ListABTestsRequest, ::AWS::BedrockAgentCore::ListABTestsResponse, "GET", "/ab-tests",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists Amazon Bedrock AgentCore Agent Insight summaries in your account
    # and Region. Use this operation to review patterns across sessions
    # before you investigate or archive an insight. The response paginates
    # the results. Use the `nextToken` parameter to retrieve additional
    # results.
    rest_operation list_agent_insights, "ListAgentInsights", ::AWS::BedrockAgentCore::ListAgentInsightsRequest, ::AWS::BedrockAgentCore::ListAgentInsightsResponse, "GET", "/agentinsights",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all batch evaluations in the account, providing summary
    # information about each evaluation's status and configuration.
    rest_operation list_batch_evaluations, "ListBatchEvaluations", ::AWS::BedrockAgentCore::ListBatchEvaluationsRequest, ::AWS::BedrockAgentCore::ListBatchEvaluationsResponse, "GET", "/evaluations/batch-evaluate",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists the generations for a dataset. AgentCore keeps a generation
    # until you delete it with `DeleteDatasetGeneration` or delete the
    # dataset. To get a generation's counts and the request it was started
    # with, call `GetDatasetGeneration`.
    rest_operation list_dataset_generations, "ListDatasetGenerations", ::AWS::BedrockAgentCore::ListDatasetGenerationsRequest, ::AWS::BedrockAgentCore::ListDatasetGenerationsResponse, "GET", "/datasets/{datasetId}/generations", path_shape: "ListDatasetGenerationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists all recommendations in the account, with optional filtering by
    # status.
    rest_operation list_recommendations, "ListRecommendations", ::AWS::BedrockAgentCore::ListRecommendationsRequest, ::AWS::BedrockAgentCore::ListRecommendationsResponse, "GET", "/recommendations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Starts a batch evaluation job that evaluates agent performance across
    # multiple sessions. Batch evaluations pull agent traces from CloudWatch
    # Logs or an existing online evaluation configuration and run specified
    # evaluators and insights against them.
    rest_operation start_batch_evaluation, "StartBatchEvaluation", ::AWS::BedrockAgentCore::StartBatchEvaluationRequest, ::AWS::BedrockAgentCore::StartBatchEvaluationResponse, "POST", "/evaluations/batch-evaluate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      idempotency_token: true

    # Starts a dataset generation, which creates examples for an existing
    # dataset from your agent's traces. The dataset must be `ACTIVE`. Each
    # generation produces one scenario type, set by `scenarioType`. When the
    # generation finishes, AgentCore adds the examples to the dataset's
    # draft. Examples that duplicate each other, or that duplicate examples
    # already in the draft, are left out.
    #
    # A dataset can have only one generation in progress at a time. While it
    # runs, requests that change the dataset's draft or publish a version
    # are rejected with a `ConflictException`.
    #
    # AgentCore reads the traces with your credentials, so you need read
    # access to the trace log groups, and to the dataset's KMS key if the
    # dataset uses a customer managed key. The draft can hold at most 1,000
    # examples, including the examples this generation can add
    # (`maxScenarios`).
    #
    # The operation returns immediately. To track progress, call
    # `GetDatasetGeneration`.
    rest_operation start_dataset_generation, "StartDatasetGeneration", ::AWS::BedrockAgentCore::StartDatasetGenerationRequest, ::AWS::BedrockAgentCore::StartDatasetGenerationResponse, "POST", "/datasets/{datasetId}/generations", path_shape: "StartDatasetGenerationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      idempotency_token: true

    # Starts a recommendation job that analyzes agent traces and generates
    # optimization suggestions for system prompts or tool descriptions to
    # improve agent performance.
    rest_operation start_recommendation, "StartRecommendation", ::AWS::BedrockAgentCore::StartRecommendationRequest, ::AWS::BedrockAgentCore::StartRecommendationResponse, "POST", "/recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Stops a running batch evaluation. Sessions that have already been
    # evaluated retain their results.
    rest_operation stop_batch_evaluation, "StopBatchEvaluation", ::AWS::BedrockAgentCore::StopBatchEvaluationRequest, ::AWS::BedrockAgentCore::StopBatchEvaluationResponse, "POST", "/evaluations/batch-evaluate/{batchEvaluationId}/stop", path_shape: "StopBatchEvaluationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Updates an A/B test's configuration, including variants, traffic
    # allocation, evaluation settings, or execution status.
    rest_operation update_ab_test, "UpdateABTest", ::AWS::BedrockAgentCore::UpdateABTestRequest, ::AWS::BedrockAgentCore::UpdateABTestResponse, "PUT", "/ab-tests/{abTestId}", path_shape: "UpdateABTestRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      idempotency_token: true

    # Updates the archive status of an Amazon Bedrock AgentCore Agent
    # Insight.
    rest_operation update_agent_insight, "UpdateAgentInsight", ::AWS::BedrockAgentCore::UpdateAgentInsightRequest, ::AWS::BedrockAgentCore::UpdateAgentInsightResponse, "PUT", "/agentinsights/{agentInsightId}", path_shape: "UpdateAgentInsightRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates multiple memory records in a single batch operation for the
    # specified memory with custom content.
    rest_operation batch_create_memory_records, "BatchCreateMemoryRecords", ::AWS::BedrockAgentCore::BatchCreateMemoryRecordsRequest, ::AWS::BedrockAgentCore::BatchCreateMemoryRecordsResponse, "POST", "/memories/{memoryId}/memoryRecords/batchCreate", path_shape: "BatchCreateMemoryRecordsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      idempotency_token: true

    # Deletes multiple memory records in a single batch operation from the
    # specified memory.
    rest_operation batch_delete_memory_records, "BatchDeleteMemoryRecords", ::AWS::BedrockAgentCore::BatchDeleteMemoryRecordsRequest, ::AWS::BedrockAgentCore::BatchDeleteMemoryRecordsResponse, "POST", "/memories/{memoryId}/memoryRecords/batchDelete", path_shape: "BatchDeleteMemoryRecordsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException]

    # Updates multiple memory records with custom content in a single batch
    # operation within the specified memory.
    rest_operation batch_update_memory_records, "BatchUpdateMemoryRecords", ::AWS::BedrockAgentCore::BatchUpdateMemoryRecordsRequest, ::AWS::BedrockAgentCore::BatchUpdateMemoryRecordsResponse, "POST", "/memories/{memoryId}/memoryRecords/batchUpdate", path_shape: "BatchUpdateMemoryRecordsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException]

    # Creates an event in an AgentCore Memory resource. Events represent
    # interactions or activities that occur within a session and are
    # associated with specific actors.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:CreateEvent` permission.
    #
    # This operation is subject to request rate limiting.
    rest_operation create_event, "CreateEvent", ::AWS::BedrockAgentCore::CreateEventRequest, ::AWS::BedrockAgentCore::CreateEventResponse, "POST", "/memories/{memoryId}/events", path_shape: "CreateEventInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidInputException, ResourceNotFoundException, RetryableConflictException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEEVENT},
      idempotency_token: true

    # Deletes an event from an AgentCore Memory resource. When you delete an
    # event, it is permanently removed.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:DeleteEvent` permission.
    rest_operation delete_event, "DeleteEvent", ::AWS::BedrockAgentCore::DeleteEventRequest, ::AWS::BedrockAgentCore::DeleteEventResponse, "DELETE", "/memories/{memoryId}/actor/{actorId}/sessions/{sessionId}/events/{eventId}", path_shape: "DeleteEventInput",
      errors: [AccessDeniedException, InvalidInputException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException]

    # Deletes a memory record from an AgentCore Memory resource. When you
    # delete a memory record, it is permanently removed.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:DeleteMemoryRecord` permission.
    rest_operation delete_memory_record, "DeleteMemoryRecord", ::AWS::BedrockAgentCore::DeleteMemoryRecordRequest, ::AWS::BedrockAgentCore::DeleteMemoryRecordResponse, "DELETE", "/memories/{memoryId}/memoryRecords/{memoryRecordId}", path_shape: "DeleteMemoryRecordInput",
      errors: [AccessDeniedException, InvalidInputException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException]

    # Retrieves information about a specific event in an AgentCore Memory
    # resource.
    #
    # To use this operation, you must have the `bedrock-agentcore:GetEvent`
    # permission.
    rest_operation get_event, "GetEvent", ::AWS::BedrockAgentCore::GetEventRequest, ::AWS::BedrockAgentCore::GetEventResponse, "GET", "/memories/{memoryId}/actor/{actorId}/sessions/{sessionId}/events/{eventId}", path_shape: "GetEventInput",
      errors: [AccessDeniedException, InvalidInputException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a specific memory record from an AgentCore Memory resource.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:GetMemoryRecord` permission.
    rest_operation get_memory_record, "GetMemoryRecord", ::AWS::BedrockAgentCore::GetMemoryRecordRequest, ::AWS::BedrockAgentCore::GetMemoryRecordResponse, "GET", "/memories/{memoryId}/memoryRecord/{memoryRecordId}", path_shape: "GetMemoryRecordInput",
      errors: [AccessDeniedException, InvalidInputException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Submits content directly for ingestion to generate long-term memory
    # records in a AgentCore Memory resource.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:IngestData` permission.
    rest_operation ingest_data, "IngestData", ::AWS::BedrockAgentCore::IngestDataRequest, ::AWS::BedrockAgentCore::IngestDataResponse, "POST", "/memories/{memoryId}/ingest", path_shape: "IngestDataInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      idempotency_token: true

    # Lists all actors in an AgentCore Memory resource. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:ListActors` permission.
    rest_operation list_actors, "ListActors", ::AWS::BedrockAgentCore::ListActorsRequest, ::AWS::BedrockAgentCore::ListActorsResponse, "POST", "/memories/{memoryId}/actors", path_shape: "ListActorsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidInputException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException]

    # Lists events in an AgentCore Memory resource based on specified
    # criteria. We recommend using pagination to ensure that the operation
    # returns quickly and successfully.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:ListEvents` permission.
    rest_operation list_events, "ListEvents", ::AWS::BedrockAgentCore::ListEventsRequest, ::AWS::BedrockAgentCore::ListEventsResponse, "POST", "/memories/{memoryId}/actor/{actorId}/sessions/{sessionId}", path_shape: "ListEventsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidInputException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all long-term memory extraction jobs that are eligible to be
    # started with optional filtering.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:ListMemoryExtractionJobs` permission.
    rest_operation list_memory_extraction_jobs, "ListMemoryExtractionJobs", ::AWS::BedrockAgentCore::ListMemoryExtractionJobsRequest, ::AWS::BedrockAgentCore::ListMemoryExtractionJobsResponse, "POST", "/memories/{memoryId}/extractionJobs", path_shape: "ListMemoryExtractionJobsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException]

    # Lists memory records in an AgentCore Memory resource based on
    # specified criteria. We recommend using pagination to ensure that the
    # operation returns quickly and successfully.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:ListMemoryRecords` permission.
    rest_operation list_memory_records, "ListMemoryRecords", ::AWS::BedrockAgentCore::ListMemoryRecordsRequest, ::AWS::BedrockAgentCore::ListMemoryRecordsResponse, "POST", "/memories/{memoryId}/memoryRecords", path_shape: "ListMemoryRecordsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidInputException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists sessions in an AgentCore Memory resource based on specified
    # criteria. We recommend using pagination to ensure that the operation
    # returns quickly and successfully.
    #
    # Empty sessions are automatically deleted after one day.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:ListSessions` permission.
    rest_operation list_sessions, "ListSessions", ::AWS::BedrockAgentCore::ListSessionsRequest, ::AWS::BedrockAgentCore::ListSessionsResponse, "POST", "/memories/{memoryId}/actor/{actorId}/sessions", path_shape: "ListSessionsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidInputException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException]

    # Searches for and retrieves memory records from an AgentCore Memory
    # resource based on specified search criteria. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:RetrieveMemoryRecords` permission.
    rest_operation retrieve_memory_records, "RetrieveMemoryRecords", ::AWS::BedrockAgentCore::RetrieveMemoryRecordsRequest, ::AWS::BedrockAgentCore::RetrieveMemoryRecordsResponse, "POST", "/memories/{memoryId}/retrieve", path_shape: "RetrieveMemoryRecordsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidInputException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Starts a memory extraction job that processes events that failed
    # extraction previously in an AgentCore Memory resource and produces
    # structured memory records. When earlier extraction attempts have left
    # events unprocessed, this job will pick up and extract those as well.
    #
    # To use this operation, you must have the
    # `bedrock-agentcore:StartMemoryExtractionJob` permission.
    rest_operation start_memory_extraction_job, "StartMemoryExtractionJob", ::AWS::BedrockAgentCore::StartMemoryExtractionJobRequest, ::AWS::BedrockAgentCore::StartMemoryExtractionJobResponse, "POST", "/memories/{memoryId}/extractionJobs/start", path_shape: "StartMemoryExtractionJobInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, ThrottledException, ValidationException],
      idempotency_token: true

    # Create a new payment instrument for a connector.
    rest_operation create_payment_instrument, "CreatePaymentInstrument", ::AWS::BedrockAgentCore::CreatePaymentInstrumentRequest, ::AWS::BedrockAgentCore::CreatePaymentInstrumentResponse, "POST", "/payments/createPaymentInstrument",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, SubscriptionRequiredException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Get a payment instrument by ID.
    rest_operation get_payment_instrument, "GetPaymentInstrument", ::AWS::BedrockAgentCore::GetPaymentInstrumentRequest, ::AWS::BedrockAgentCore::GetPaymentInstrumentResponse, "POST", "/payments/getPaymentInstrument",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a payment instrument. This is a soft delete operation that
    # preserves the record for audit and compliance purposes.
    rest_operation delete_payment_instrument, "DeletePaymentInstrument", ::AWS::BedrockAgentCore::DeletePaymentInstrumentRequest, ::AWS::BedrockAgentCore::DeletePaymentInstrumentResponse, "POST", "/payments/deletePaymentInstrument",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List payment instruments for a manager.
    rest_operation list_payment_instruments, "ListPaymentInstruments", ::AWS::BedrockAgentCore::ListPaymentInstrumentsRequest, ::AWS::BedrockAgentCore::ListPaymentInstrumentsResponse, "POST", "/payments/listPaymentInstruments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Get the balance of a payment instrument.
    rest_operation get_payment_instrument_balance, "GetPaymentInstrumentBalance", ::AWS::BedrockAgentCore::GetPaymentInstrumentBalanceRequest, ::AWS::BedrockAgentCore::GetPaymentInstrumentBalanceResponse, "POST", "/payments/getPaymentInstrumentBalance",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Amazon Bedrock AgentCore Payments (AgentCore Payments) lets you create
    # and manage payment intents, which represent a buyer's intention to pay
    # a merchant. `CreatePaymentIntent` creates a payment intent that
    # records the checkout details, such as the line items, the total
    # amount, and the return URL, and the payment connector that processes
    # the payment.
    #
    # Before the payment can proceed, the buyer approves the payment intent
    # through the URL that `CreateBuyerApprovalUrl` returns.
    rest_operation create_payment_intent, "CreatePaymentIntent", ::AWS::BedrockAgentCore::CreatePaymentIntentRequest, ::AWS::BedrockAgentCore::CreatePaymentIntentResponse, "POST", "/payments/createPaymentIntent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets a payment intent, including its checkout details, status, and
    # captures.
    rest_operation get_payment_intent, "GetPaymentIntent", ::AWS::BedrockAgentCore::GetPaymentIntentRequest, ::AWS::BedrockAgentCore::GetPaymentIntentResponse, "POST", "/payments/getPaymentIntent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Authorizes a payment intent with its payment connector. For the
    # `FUTURE` capture strategy, the funds are held and the payment intent
    # moves to `AUTHORIZED`. For the `INSTANT` capture strategy, the funds
    # are captured and the payment intent moves to `CAPTURED`.
    #
    # For Stripe, this operation verifies the authorization that the buyer
    # confirmed in the browser. For PayPal and Amazon Pay, this operation
    # creates the authorization with the payment provider.
    rest_operation authorize_payment_intent, "AuthorizePaymentIntent", ::AWS::BedrockAgentCore::AuthorizePaymentIntentRequest, ::AWS::BedrockAgentCore::AuthorizePaymentIntentResponse, "POST", "/payments/authorizePaymentIntent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Cancels a payment intent that hasn't been captured. You can cancel a
    # payment intent in the `CREATED`, `INITIATED`, or `AUTHORIZED` status.
    # A payment intent that the payment provider has authorized has its
    # authorization released (voided). The payment intent moves to
    # `CANCELLED`.
    #
    # Supported for Stripe, PayPal, and Amazon Pay payment connectors. For
    # the `SETUP` capture strategy, cancellation is supported for Stripe
    # only.
    rest_operation cancel_payment_intent, "CancelPaymentIntent", ::AWS::BedrockAgentCore::CancelPaymentIntentRequest, ::AWS::BedrockAgentCore::CancelPaymentIntentResponse, "POST", "/payments/cancelPaymentIntent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Captures funds for a payment intent. For the `FUTURE` capture
    # strategy, this operation captures funds that were held at
    # authorization. For the `SETUP` capture strategy, it charges the saved
    # payment method off-session. You don't call this operation for the
    # `INSTANT` capture strategy, which captures the funds at authorization.
    #
    # The payment intent moves to `CAPTURED` when the full amount is
    # captured, or to `PARTIALLY_CAPTURED` when part of it is. Supported for
    # Stripe, PayPal, and Amazon Pay payment connectors. Amazon Pay supports
    # one capture per authorization.
    #
    # If the payment provider accepts the capture but hasn't settled it yet,
    # for example a PayPal capture with the status `PENDING`, the capture is
    # returned with the status `CAPTURE_PENDING`. A pending capture isn't
    # counted in the payment intent's `capturedAmount`, and the payment
    # intent status doesn't change. Don't retry with a new `clientToken`,
    # because the capture already exists with the payment provider. Later
    # `CapturePaymentIntent` calls refresh pending captures, and
    # `GetPaymentIntent` lists them.
    rest_operation capture_payment_intent, "CapturePaymentIntent", ::AWS::BedrockAgentCore::CapturePaymentIntentRequest, ::AWS::BedrockAgentCore::CapturePaymentIntentResponse, "POST", "/payments/capturePaymentIntent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a URL that the buyer opens to approve the current version of a
    # payment intent. The URL is opaque, and it must first be opened before
    # the time in `expiresAt`.
    rest_operation create_buyer_approval_url, "CreateBuyerApprovalUrl", ::AWS::BedrockAgentCore::CreateBuyerApprovalUrlRequest, ::AWS::BedrockAgentCore::CreateBuyerApprovalUrlResponse, "POST", "/payments/createBuyerApprovalUrl",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Initiates a payment intent with its payment connector after the buyer
    # approves it. This operation creates a payment session with the payment
    # provider, and it succeeds only after buyer approval is confirmed for
    # the current version of the payment intent. The payment connector is
    # the one that you specified when you created the payment intent.
    rest_operation initiate_payment_intent, "InitiatePaymentIntent", ::AWS::BedrockAgentCore::InitiatePaymentIntentRequest, ::AWS::BedrockAgentCore::InitiatePaymentIntentResponse, "POST", "/payments/initiatePaymentIntent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Create a new payment session.
    rest_operation create_payment_session, "CreatePaymentSession", ::AWS::BedrockAgentCore::CreatePaymentSessionRequest, ::AWS::BedrockAgentCore::CreatePaymentSessionResponse, "POST", "/payments/createPaymentSession",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, SubscriptionRequiredException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Get a payment session.
    rest_operation get_payment_session, "GetPaymentSession", ::AWS::BedrockAgentCore::GetPaymentSessionRequest, ::AWS::BedrockAgentCore::GetPaymentSessionResponse, "POST", "/payments/getPaymentSession",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a payment session. This permanently removes the payment
    # session record.
    rest_operation delete_payment_session, "DeletePaymentSession", ::AWS::BedrockAgentCore::DeletePaymentSessionRequest, ::AWS::BedrockAgentCore::DeletePaymentSessionResponse, "POST", "/payments/deletePaymentSession",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List payment sessions.
    rest_operation list_payment_sessions, "ListPaymentSessions", ::AWS::BedrockAgentCore::ListPaymentSessionsRequest, ::AWS::BedrockAgentCore::ListPaymentSessionsResponse, "POST", "/payments/listPaymentSessions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Processes a payment using a payment instrument within a payment
    # session.
    rest_operation process_payment, "ProcessPayment", ::AWS::BedrockAgentCore::ProcessPaymentRequest, ::AWS::BedrockAgentCore::ProcessPaymentResponse, "POST", "/payments/processPayment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, SubscriptionRequiredException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # **Deprecated since 2026-10-30.** Legacy Amazon Bedrock AgentCore
    # Registry reached end of support on 2026-10-30. Use AWS Agent Registry
    # instead.
    #
    # Searches for registry records using semantic, lexical, or hybrid
    # queries. Returns metadata for matching records ordered by relevance
    # within the specified registry.
    @[Deprecated("Legacy Amazon Bedrock AgentCore Registry reached end of support on 2026-10-30. Use AWS Agent Registry instead. (since 2026-10-30)")]
    rest_operation search_registry_records, "SearchRegistryRecords", ::AWS::BedrockAgentCore::SearchRegistryRecordsRequest, ::AWS::BedrockAgentCore::SearchRegistryRecordsResponse, "POST", "/registry-records/search",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_ab_tests_pages(input : ListABTestsRequest) : ::Iterator(ListABTestsResponse)
      Paginators::ListABTests.new(self, input)
    end

    define_kwargs_overload(:list_ab_tests_pages, ListABTestsRequest, ::Iterator(ListABTestsResponse))

    def list_ab_tests_each_item(input : ListABTestsRequest) : ::Iterator(ABTestSummary)
      list_ab_tests_pages(input).flat_map do |page|
        page.ab_tests || ::Array(ABTestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ab_tests_each_item, ListABTestsRequest, ::Iterator(ABTestSummary))

    def list_agent_insights_pages(input : ListAgentInsightsRequest) : ::Iterator(ListAgentInsightsResponse)
      Paginators::ListAgentInsights.new(self, input)
    end

    define_kwargs_overload(:list_agent_insights_pages, ListAgentInsightsRequest, ::Iterator(ListAgentInsightsResponse))

    def list_agent_insights_each_item(input : ListAgentInsightsRequest) : ::Iterator(AgentInsightSummary)
      list_agent_insights_pages(input).flat_map do |page|
        page.agent_insights || ::Array(AgentInsightSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_insights_each_item, ListAgentInsightsRequest, ::Iterator(AgentInsightSummary))

    def list_batch_evaluations_pages(input : ListBatchEvaluationsRequest) : ::Iterator(ListBatchEvaluationsResponse)
      Paginators::ListBatchEvaluations.new(self, input)
    end

    define_kwargs_overload(:list_batch_evaluations_pages, ListBatchEvaluationsRequest, ::Iterator(ListBatchEvaluationsResponse))

    def list_batch_evaluations_each_item(input : ListBatchEvaluationsRequest) : ::Iterator(BatchEvaluationSummary)
      list_batch_evaluations_pages(input).flat_map do |page|
        page.batch_evaluations || ::Array(BatchEvaluationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_batch_evaluations_each_item, ListBatchEvaluationsRequest, ::Iterator(BatchEvaluationSummary))

    def list_dataset_generations_pages(input : ListDatasetGenerationsRequest) : ::Iterator(ListDatasetGenerationsResponse)
      Paginators::ListDatasetGenerations.new(self, input)
    end

    define_kwargs_overload(:list_dataset_generations_pages, ListDatasetGenerationsRequest, ::Iterator(ListDatasetGenerationsResponse))

    def list_dataset_generations_each_item(input : ListDatasetGenerationsRequest) : ::Iterator(DatasetGenerationSummary)
      list_dataset_generations_pages(input).flat_map do |page|
        page.dataset_generations || ::Array(DatasetGenerationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_generations_each_item, ListDatasetGenerationsRequest, ::Iterator(DatasetGenerationSummary))

    def list_recommendations_pages(input : ListRecommendationsRequest) : ::Iterator(ListRecommendationsResponse)
      Paginators::ListRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_recommendations_pages, ListRecommendationsRequest, ::Iterator(ListRecommendationsResponse))

    def list_recommendations_each_item(input : ListRecommendationsRequest) : ::Iterator(RecommendationSummary)
      list_recommendations_pages(input).flat_map do |page|
        page.recommendation_summaries || ::Array(RecommendationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendations_each_item, ListRecommendationsRequest, ::Iterator(RecommendationSummary))

    def list_actors_pages(input : ListActorsRequest) : ::Iterator(ListActorsResponse)
      Paginators::ListActors.new(self, input)
    end

    define_kwargs_overload(:list_actors_pages, ListActorsRequest, ::Iterator(ListActorsResponse))

    def list_actors_each_item(input : ListActorsRequest) : ::Iterator(ActorSummary)
      list_actors_pages(input).flat_map do |page|
        page.actor_summaries || ::Array(ActorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_actors_each_item, ListActorsRequest, ::Iterator(ActorSummary))

    def list_events_pages(input : ListEventsRequest) : ::Iterator(ListEventsResponse)
      Paginators::ListEvents.new(self, input)
    end

    define_kwargs_overload(:list_events_pages, ListEventsRequest, ::Iterator(ListEventsResponse))

    def list_events_each_item(input : ListEventsRequest) : ::Iterator(Event)
      list_events_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_events_each_item, ListEventsRequest, ::Iterator(Event))

    def list_memory_extraction_jobs_pages(input : ListMemoryExtractionJobsRequest) : ::Iterator(ListMemoryExtractionJobsResponse)
      Paginators::ListMemoryExtractionJobs.new(self, input)
    end

    define_kwargs_overload(:list_memory_extraction_jobs_pages, ListMemoryExtractionJobsRequest, ::Iterator(ListMemoryExtractionJobsResponse))

    def list_memory_extraction_jobs_each_item(input : ListMemoryExtractionJobsRequest) : ::Iterator(ExtractionJobMetadata)
      list_memory_extraction_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(ExtractionJobMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_memory_extraction_jobs_each_item, ListMemoryExtractionJobsRequest, ::Iterator(ExtractionJobMetadata))

    def list_memory_records_pages(input : ListMemoryRecordsRequest) : ::Iterator(ListMemoryRecordsResponse)
      Paginators::ListMemoryRecords.new(self, input)
    end

    define_kwargs_overload(:list_memory_records_pages, ListMemoryRecordsRequest, ::Iterator(ListMemoryRecordsResponse))

    def list_memory_records_each_item(input : ListMemoryRecordsRequest) : ::Iterator(MemoryRecordSummary)
      list_memory_records_pages(input).flat_map do |page|
        page.memory_record_summaries || ::Array(MemoryRecordSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_memory_records_each_item, ListMemoryRecordsRequest, ::Iterator(MemoryRecordSummary))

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

    def retrieve_memory_records_pages(input : RetrieveMemoryRecordsRequest) : ::Iterator(RetrieveMemoryRecordsResponse)
      Paginators::RetrieveMemoryRecords.new(self, input)
    end

    define_kwargs_overload(:retrieve_memory_records_pages, RetrieveMemoryRecordsRequest, ::Iterator(RetrieveMemoryRecordsResponse))

    def retrieve_memory_records_each_item(input : RetrieveMemoryRecordsRequest) : ::Iterator(MemoryRecordSummary)
      retrieve_memory_records_pages(input).flat_map do |page|
        page.memory_record_summaries || ::Array(MemoryRecordSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:retrieve_memory_records_each_item, RetrieveMemoryRecordsRequest, ::Iterator(MemoryRecordSummary))

    def list_payment_instruments_pages(input : ListPaymentInstrumentsRequest) : ::Iterator(ListPaymentInstrumentsResponse)
      Paginators::ListPaymentInstruments.new(self, input)
    end

    define_kwargs_overload(:list_payment_instruments_pages, ListPaymentInstrumentsRequest, ::Iterator(ListPaymentInstrumentsResponse))

    def list_payment_instruments_each_item(input : ListPaymentInstrumentsRequest) : ::Iterator(PaymentInstrumentSummary)
      list_payment_instruments_pages(input).flat_map do |page|
        page.payment_instruments || ::Array(PaymentInstrumentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_payment_instruments_each_item, ListPaymentInstrumentsRequest, ::Iterator(PaymentInstrumentSummary))

    def list_payment_sessions_pages(input : ListPaymentSessionsRequest) : ::Iterator(ListPaymentSessionsResponse)
      Paginators::ListPaymentSessions.new(self, input)
    end

    define_kwargs_overload(:list_payment_sessions_pages, ListPaymentSessionsRequest, ::Iterator(ListPaymentSessionsResponse))

    def list_payment_sessions_each_item(input : ListPaymentSessionsRequest) : ::Iterator(PaymentSessionSummary)
      list_payment_sessions_pages(input).flat_map do |page|
        page.payment_sessions || ::Array(PaymentSessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_payment_sessions_each_item, ListPaymentSessionsRequest, ::Iterator(PaymentSessionSummary))
    OPERATIONS = {
      {name: :complete_resource_token_auth, input: CompleteResourceTokenAuthRequest, output: CompleteResourceTokenAuthResponse, kind: :request},
      {name: :get_resource_api_key, input: GetResourceApiKeyRequest, output: GetResourceApiKeyResponse, kind: :request},
      {name: :get_resource_oauth2_token, input: GetResourceOauth2TokenRequest, output: GetResourceOauth2TokenResponse, kind: :request},
      {name: :get_resource_payment_token, input: GetResourcePaymentTokenRequest, output: GetResourcePaymentTokenResponse, kind: :request},
      {name: :get_workload_access_token, input: GetWorkloadAccessTokenRequest, output: GetWorkloadAccessTokenResponse, kind: :request},
      {name: :get_workload_access_token_for_jwt, input: GetWorkloadAccessTokenForJWTRequest, output: GetWorkloadAccessTokenForJWTResponse, kind: :request},
      {name: :get_workload_access_token_for_user_id, input: GetWorkloadAccessTokenForUserIdRequest, output: GetWorkloadAccessTokenForUserIdResponse, kind: :request},
      {name: :invoke_code_interpreter, input: InvokeCodeInterpreterRequest, output: InvokeCodeInterpreterResponse, kind: :event_stream},
      {name: :invoke_harness, input: InvokeHarnessRequest, output: InvokeHarnessResponse, kind: :event_stream},
      {name: :invoke_web_search, input: InvokeWebSearchRequest, output: InvokeWebSearchResponse, kind: :request},
      {name: :get_agent_card, input: GetAgentCardRequest, output: GetAgentCardResponse, kind: :request},
      {name: :invoke_agent_runtime, input: InvokeAgentRuntimeRequest, output: InvokeAgentRuntimeResponse, kind: :streaming},
      {name: :invoke_agent_runtime_command, input: InvokeAgentRuntimeCommandRequest, output: InvokeAgentRuntimeCommandResponse, kind: :event_stream},
      {name: :stop_runtime_session, input: StopRuntimeSessionRequest, output: StopRuntimeSessionResponse, kind: :request},
      {name: :save_browser_session_profile, input: SaveBrowserSessionProfileRequest, output: SaveBrowserSessionProfileResponse, kind: :request},
      {name: :get_browser_session, input: GetBrowserSessionRequest, output: GetBrowserSessionResponse, kind: :request},
      {name: :invoke_browser, input: InvokeBrowserRequest, output: InvokeBrowserResponse, kind: :request},
      {name: :list_browser_sessions, input: ListBrowserSessionsRequest, output: ListBrowserSessionsResponse, kind: :request},
      {name: :start_browser_session, input: StartBrowserSessionRequest, output: StartBrowserSessionResponse, kind: :request},
      {name: :stop_browser_session, input: StopBrowserSessionRequest, output: StopBrowserSessionResponse, kind: :request},
      {name: :update_browser_stream, input: UpdateBrowserStreamRequest, output: UpdateBrowserStreamResponse, kind: :request},
      {name: :delete_capacity_provider_session, input: DeleteCapacityProviderSessionRequest, output: DeleteCapacityProviderSessionResponse, kind: :request},
      {name: :get_code_interpreter_session, input: GetCodeInterpreterSessionRequest, output: GetCodeInterpreterSessionResponse, kind: :request},
      {name: :list_code_interpreter_sessions, input: ListCodeInterpreterSessionsRequest, output: ListCodeInterpreterSessionsResponse, kind: :request},
      {name: :start_code_interpreter_session, input: StartCodeInterpreterSessionRequest, output: StartCodeInterpreterSessionResponse, kind: :request},
      {name: :stop_code_interpreter_session, input: StopCodeInterpreterSessionRequest, output: StopCodeInterpreterSessionResponse, kind: :request},
      {name: :create_ab_test, input: CreateABTestRequest, output: CreateABTestResponse, kind: :request},
      {name: :delete_ab_test, input: DeleteABTestRequest, output: DeleteABTestResponse, kind: :request},
      {name: :delete_batch_evaluation, input: DeleteBatchEvaluationRequest, output: DeleteBatchEvaluationResponse, kind: :request},
      {name: :delete_dataset_generation, input: DeleteDatasetGenerationRequest, output: DeleteDatasetGenerationResponse, kind: :request},
      {name: :delete_recommendation, input: DeleteRecommendationRequest, output: DeleteRecommendationResponse, kind: :request},
      {name: :evaluate, input: EvaluateRequest, output: EvaluateResponse, kind: :request},
      {name: :get_ab_test, input: GetABTestRequest, output: GetABTestResponse, kind: :request},
      {name: :get_agent_insight, input: GetAgentInsightRequest, output: GetAgentInsightResponse, kind: :request},
      {name: :get_batch_evaluation, input: GetBatchEvaluationRequest, output: GetBatchEvaluationResponse, kind: :request},
      {name: :get_dataset_generation, input: GetDatasetGenerationRequest, output: GetDatasetGenerationResponse, kind: :request},
      {name: :get_recommendation, input: GetRecommendationRequest, output: GetRecommendationResponse, kind: :request},
      {name: :list_ab_tests, input: ListABTestsRequest, output: ListABTestsResponse, kind: :request},
      {name: :list_agent_insights, input: ListAgentInsightsRequest, output: ListAgentInsightsResponse, kind: :request},
      {name: :list_batch_evaluations, input: ListBatchEvaluationsRequest, output: ListBatchEvaluationsResponse, kind: :request},
      {name: :list_dataset_generations, input: ListDatasetGenerationsRequest, output: ListDatasetGenerationsResponse, kind: :request},
      {name: :list_recommendations, input: ListRecommendationsRequest, output: ListRecommendationsResponse, kind: :request},
      {name: :start_batch_evaluation, input: StartBatchEvaluationRequest, output: StartBatchEvaluationResponse, kind: :request},
      {name: :start_dataset_generation, input: StartDatasetGenerationRequest, output: StartDatasetGenerationResponse, kind: :request},
      {name: :start_recommendation, input: StartRecommendationRequest, output: StartRecommendationResponse, kind: :request},
      {name: :stop_batch_evaluation, input: StopBatchEvaluationRequest, output: StopBatchEvaluationResponse, kind: :request},
      {name: :update_ab_test, input: UpdateABTestRequest, output: UpdateABTestResponse, kind: :request},
      {name: :update_agent_insight, input: UpdateAgentInsightRequest, output: UpdateAgentInsightResponse, kind: :request},
      {name: :batch_create_memory_records, input: BatchCreateMemoryRecordsRequest, output: BatchCreateMemoryRecordsResponse, kind: :request},
      {name: :batch_delete_memory_records, input: BatchDeleteMemoryRecordsRequest, output: BatchDeleteMemoryRecordsResponse, kind: :request},
      {name: :batch_update_memory_records, input: BatchUpdateMemoryRecordsRequest, output: BatchUpdateMemoryRecordsResponse, kind: :request},
      {name: :create_event, input: CreateEventRequest, output: CreateEventResponse, kind: :request},
      {name: :delete_event, input: DeleteEventRequest, output: DeleteEventResponse, kind: :request},
      {name: :delete_memory_record, input: DeleteMemoryRecordRequest, output: DeleteMemoryRecordResponse, kind: :request},
      {name: :get_event, input: GetEventRequest, output: GetEventResponse, kind: :request},
      {name: :get_memory_record, input: GetMemoryRecordRequest, output: GetMemoryRecordResponse, kind: :request},
      {name: :ingest_data, input: IngestDataRequest, output: IngestDataResponse, kind: :request},
      {name: :list_actors, input: ListActorsRequest, output: ListActorsResponse, kind: :request},
      {name: :list_events, input: ListEventsRequest, output: ListEventsResponse, kind: :request},
      {name: :list_memory_extraction_jobs, input: ListMemoryExtractionJobsRequest, output: ListMemoryExtractionJobsResponse, kind: :request},
      {name: :list_memory_records, input: ListMemoryRecordsRequest, output: ListMemoryRecordsResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :retrieve_memory_records, input: RetrieveMemoryRecordsRequest, output: RetrieveMemoryRecordsResponse, kind: :request},
      {name: :start_memory_extraction_job, input: StartMemoryExtractionJobRequest, output: StartMemoryExtractionJobResponse, kind: :request},
      {name: :create_payment_instrument, input: CreatePaymentInstrumentRequest, output: CreatePaymentInstrumentResponse, kind: :request},
      {name: :get_payment_instrument, input: GetPaymentInstrumentRequest, output: GetPaymentInstrumentResponse, kind: :request},
      {name: :delete_payment_instrument, input: DeletePaymentInstrumentRequest, output: DeletePaymentInstrumentResponse, kind: :request},
      {name: :list_payment_instruments, input: ListPaymentInstrumentsRequest, output: ListPaymentInstrumentsResponse, kind: :request},
      {name: :get_payment_instrument_balance, input: GetPaymentInstrumentBalanceRequest, output: GetPaymentInstrumentBalanceResponse, kind: :request},
      {name: :create_payment_intent, input: CreatePaymentIntentRequest, output: CreatePaymentIntentResponse, kind: :request},
      {name: :get_payment_intent, input: GetPaymentIntentRequest, output: GetPaymentIntentResponse, kind: :request},
      {name: :authorize_payment_intent, input: AuthorizePaymentIntentRequest, output: AuthorizePaymentIntentResponse, kind: :request},
      {name: :cancel_payment_intent, input: CancelPaymentIntentRequest, output: CancelPaymentIntentResponse, kind: :request},
      {name: :capture_payment_intent, input: CapturePaymentIntentRequest, output: CapturePaymentIntentResponse, kind: :request},
      {name: :create_buyer_approval_url, input: CreateBuyerApprovalUrlRequest, output: CreateBuyerApprovalUrlResponse, kind: :request},
      {name: :initiate_payment_intent, input: InitiatePaymentIntentRequest, output: InitiatePaymentIntentResponse, kind: :request},
      {name: :create_payment_session, input: CreatePaymentSessionRequest, output: CreatePaymentSessionResponse, kind: :request},
      {name: :get_payment_session, input: GetPaymentSessionRequest, output: GetPaymentSessionResponse, kind: :request},
      {name: :delete_payment_session, input: DeletePaymentSessionRequest, output: DeletePaymentSessionResponse, kind: :request},
      {name: :list_payment_sessions, input: ListPaymentSessionsRequest, output: ListPaymentSessionsResponse, kind: :request},
      {name: :process_payment, input: ProcessPaymentRequest, output: ProcessPaymentResponse, kind: :request},
      {name: :search_registry_records, input: SearchRegistryRecordsRequest, output: SearchRegistryRecordsResponse, kind: :request},
    }
  end
end
