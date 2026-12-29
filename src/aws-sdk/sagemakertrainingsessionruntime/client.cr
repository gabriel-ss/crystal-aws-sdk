require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SageMakerTrainingSessionRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("training-session-runtime.sagemaker", config, signing_name: "sagemaker", sdk_id: "SageMakerTrainingSessionRuntime")
    end

    # Submits an asynchronous sampling operation to generate text or compute
    # log-probabilities from the model associated with the specified
    # training session. The session must be in `Running` or `Blocked` state.
    # Use `GetSamplingOperationResult` to poll for the result.
    rest_operation execute_sampling_operation, "ExecuteSamplingOperation", ::AWS::SageMakerTrainingSessionRuntime::ExecuteSamplingOperationRequest, ::AWS::SageMakerTrainingSessionRuntime::ExecuteSamplingOperationResponse, "POST", "/v1/training-sessions/{trainingSessionName}/sampling-operations", path_shape: "ExecuteSamplingOperationInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Submits an asynchronous training operation to the specified training
    # session. The service executes operations in sequence number order. The
    # session must be in `Running` or `Blocked` state. Use
    # `GetTrainingOperationResult` to poll for the result. Supported
    # operation types: `forward`, `forwardBackward`, `optimizerStep`,
    # `saveWeights`, `saveState`, and `loadState`.
    rest_operation execute_training_operation, "ExecuteTrainingOperation", ::AWS::SageMakerTrainingSessionRuntime::ExecuteTrainingOperationRequest, ::AWS::SageMakerTrainingSessionRuntime::ExecuteTrainingOperationResponse, "POST", "/v1/training-sessions/{trainingSessionName}/operations", path_shape: "ExecuteTrainingOperationInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the current status and result of a previously submitted
    # sampling operation. Poll this operation until the status reaches a
    # terminal state (Completed or Failed).
    rest_operation get_sampling_operation_result, "GetSamplingOperationResult", ::AWS::SageMakerTrainingSessionRuntime::GetSamplingOperationResultRequest, ::AWS::SageMakerTrainingSessionRuntime::GetSamplingOperationResultResponse, "GET", "/v1/training-sessions/{trainingSessionName}/sampling-operations/{operationId}", path_shape: "GetSamplingOperationResultInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the current status and result of a previously submitted
    # training operation. Poll this operation until the status reaches a
    # terminal state (Completed, Failed, or Skipped).
    rest_operation get_training_operation_result, "GetTrainingOperationResult", ::AWS::SageMakerTrainingSessionRuntime::GetTrainingOperationResultRequest, ::AWS::SageMakerTrainingSessionRuntime::GetTrainingOperationResultResponse, "GET", "/v1/training-sessions/{trainingSessionName}/operations/{operationId}", path_shape: "GetTrainingOperationResultInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sends an inference request to the model associated with the specified
    # training session and returns the response synchronously. The service
    # passes the request and response bodies to and from the model without
    # modification.
    rest_operation sample_training_session, "SampleTrainingSession", ::AWS::SageMakerTrainingSessionRuntime::SampleTrainingSessionRequest, ::AWS::SageMakerTrainingSessionRuntime::SampleTrainingSessionResponse, "POST", "/training-sessions/{trainingSessionName}/sample", path_shape: "SampleTrainingSessionInput", decode: :response,
      body: input.body, content_type: "application/octet-stream",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Streams inference responses from the model associated with the
    # specified training session. Use this operation for real-time
    # token-by-token generation. The service passes the request body to the
    # model without modification.
    def sample_training_session_with_response_stream(input : SampleTrainingSessionWithResponseStreamRequest, &__user_block : SampleTrainingSessionWithResponseStreamResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/training-sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.training_session_name, "SampleTrainingSessionWithResponseStreamInput", "training_session_name"))), "/sample-with-response-stream"}.join("")
      headers = input.make_headers
      body = input.body
      stream_exec("POST", path, "SampleTrainingSessionWithResponseStream", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true), endpoint_params: ::AWS::SageMakerTrainingSessionRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::SageMakerTrainingSessionRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(SampleTrainingSessionWithResponseStreamResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:sample_training_session_with_response_stream, ::AWS::SageMakerTrainingSessionRuntime::SampleTrainingSessionWithResponseStreamRequest, ::AWS::SageMakerTrainingSessionRuntime::SampleTrainingSessionWithResponseStreamResponse)

    def sample_training_session_with_response_stream(input : SampleTrainingSessionWithResponseStreamRequest) : SampleTrainingSessionWithResponseStreamResponse
      input.validate! if @config.validate_input?
      path = {"/training-sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.training_session_name, "SampleTrainingSessionWithResponseStreamInput", "training_session_name"))), "/sample-with-response-stream"}.join("")
      headers = input.make_headers
      body = input.body
      __captured : SampleTrainingSessionWithResponseStreamResponse? = nil
      stream_exec("POST", path, "SampleTrainingSessionWithResponseStream", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true), endpoint_params: ::AWS::SageMakerTrainingSessionRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::SageMakerTrainingSessionRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = SampleTrainingSessionWithResponseStreamResponse.from_streaming_response(__response)
          if __body = __resp.body
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.body = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "ConflictException"         then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException" then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:sample_training_session_with_response_stream, ::AWS::SageMakerTrainingSessionRuntime::SampleTrainingSessionWithResponseStreamRequest, ::AWS::SageMakerTrainingSessionRuntime::SampleTrainingSessionWithResponseStreamResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _sample_training_session_with_response_stream_request_parts(input : SampleTrainingSessionWithResponseStreamRequest) : ::AWS::PreparedRequest(::AWS::SageMakerTrainingSessionRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/training-sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.training_session_name, "SampleTrainingSessionWithResponseStreamInput", "training_session_name"))), "/sample-with-response-stream"}.join("")
      ::AWS::PreparedRequest(::AWS::SageMakerTrainingSessionRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "SampleTrainingSessionWithResponseStream",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::SageMakerTrainingSessionRuntime::Client::EndpointParams.new,
        body: input.body,
        content_type: "application/octet-stream",
      )
    end

    OPERATIONS = {
      {name: :execute_sampling_operation, input: ExecuteSamplingOperationRequest, output: ExecuteSamplingOperationResponse, kind: :request},
      {name: :execute_training_operation, input: ExecuteTrainingOperationRequest, output: ExecuteTrainingOperationResponse, kind: :request},
      {name: :get_sampling_operation_result, input: GetSamplingOperationResultRequest, output: GetSamplingOperationResultResponse, kind: :request},
      {name: :get_training_operation_result, input: GetTrainingOperationResultRequest, output: GetTrainingOperationResultResponse, kind: :request},
      {name: :sample_training_session, input: SampleTrainingSessionRequest, output: SampleTrainingSessionResponse, kind: :request},
      {name: :sample_training_session_with_response_stream, input: SampleTrainingSessionWithResponseStreamRequest, output: SampleTrainingSessionWithResponseStreamResponse, kind: :streaming},
    }
  end
end
