require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SagemakerJobRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("job-runtime.sagemaker", config, signing_name: "sagemaker", sdk_id: "SagemakerJobRuntime")
    end

    private RETRYABLE_ERRORS_COMPLETEROLLOUT          = ::Set(::String){"InternalServiceError", "ThrottlingException"}
    private RETRYABLE_ERRORS_SAMPLE                   = ::Set(::String){"InternalServiceError", "ThrottlingException"}
    private RETRYABLE_ERRORS_SAMPLEWITHRESPONSESTREAM = ::Set(::String){"InternalServiceError", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEREWARD             = ::Set(::String){"InternalServiceError", "ThrottlingException"}
    # Marks a rollout as complete, indicating that no further turns will be
    # appended to the trajectory. After calling this operation, the
    # trajectory is sealed and eligible for reward submission via the
    # UpdateReward operation.
    rest_operation complete_rollout, "CompleteRollout", ::AWS::SagemakerJobRuntime::CompleteRolloutRequest, ::AWS::SagemakerJobRuntime::CompleteRolloutResponse, "POST", "/complete-rollout",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceError, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_COMPLETEROLLOUT},
      idempotency_token: true

    # Sends an inference request to the model during a job execution. The
    # request and response bodies are forwarded to and from the model
    # without modification. Each turn (prompt and response) is captured for
    # later use.
    rest_operation sample, "Sample", ::AWS::SagemakerJobRuntime::SampleRequest, ::AWS::SagemakerJobRuntime::SampleResponse, "POST", "/sample", decode: :response,
      body: input.body, content_type: "application/octet-stream",
      errors: [AccessDeniedException, InternalServiceError, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SAMPLE}

    # Sends a streaming inference request to the model during a job
    # execution. Returns the response as a stream of payload chunks. Each
    # turn is captured for later use.
    def sample_with_response_stream(input : SampleWithResponseStreamRequest, &__user_block : SampleWithResponseStreamResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/sample-with-response-stream"
      headers = input.make_headers
      body = input.body
      stream_exec("POST", path, "SampleWithResponseStream", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_SAMPLEWITHRESPONSESTREAM), endpoint_params: ::AWS::SagemakerJobRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::SagemakerJobRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(SampleWithResponseStreamResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServiceError"          then raise InternalServiceError.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:sample_with_response_stream, ::AWS::SagemakerJobRuntime::SampleWithResponseStreamRequest, ::AWS::SagemakerJobRuntime::SampleWithResponseStreamResponse)

    def sample_with_response_stream(input : SampleWithResponseStreamRequest) : SampleWithResponseStreamResponse
      input.validate! if @config.validate_input?
      path = "/sample-with-response-stream"
      headers = input.make_headers
      body = input.body
      __captured : SampleWithResponseStreamResponse? = nil
      stream_exec("POST", path, "SampleWithResponseStream", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_SAMPLEWITHRESPONSESTREAM), endpoint_params: ::AWS::SagemakerJobRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::SagemakerJobRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = SampleWithResponseStreamResponse.from_streaming_response(__response)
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
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServiceError"          then raise InternalServiceError.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:sample_with_response_stream, ::AWS::SagemakerJobRuntime::SampleWithResponseStreamRequest, ::AWS::SagemakerJobRuntime::SampleWithResponseStreamResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _sample_with_response_stream_request_parts(input : SampleWithResponseStreamRequest) : ::AWS::PreparedRequest(::AWS::SagemakerJobRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/sample-with-response-stream"
      ::AWS::PreparedRequest(::AWS::SagemakerJobRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "SampleWithResponseStream",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::SagemakerJobRuntime::Client::EndpointParams.new,
        body: input.body,
        content_type: "application/octet-stream",
      )
    end

    # Updates the reward values for a trajectory and transitions it to
    # reward-received status, signaling that it is eligible for processing.
    # Call this operation after CompleteRollout to provide the computed
    # reward scores.
    rest_operation update_reward, "UpdateReward", ::AWS::SagemakerJobRuntime::UpdateRewardRequest, ::AWS::SagemakerJobRuntime::UpdateRewardResponse, "POST", "/update-reward",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceError, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEREWARD},
      idempotency_token: true

    OPERATIONS = {
      {name: :complete_rollout, input: CompleteRolloutRequest, output: CompleteRolloutResponse, kind: :request},
      {name: :sample, input: SampleRequest, output: SampleResponse, kind: :request},
      {name: :sample_with_response_stream, input: SampleWithResponseStreamRequest, output: SampleWithResponseStreamResponse, kind: :streaming},
      {name: :update_reward, input: UpdateRewardRequest, output: UpdateRewardResponse, kind: :request},
    }
  end
end
