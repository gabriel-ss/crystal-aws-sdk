require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BedrockRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("bedrock-runtime", config, signing_name: "bedrock", sdk_id: "Bedrock Runtime", bearer_auth_env_key: "bedrock")
    end

    private RETRYABLE_ERRORS_CONVERSE                      = ::Set(::String){"ModelNotReadyException"}
    private RETRYABLE_ERRORS_CONVERSESTREAM                = ::Set(::String){"ModelNotReadyException"}
    private RETRYABLE_ERRORS_INVOKEMODEL                   = ::Set(::String){"ModelNotReadyException"}
    private RETRYABLE_ERRORS_INVOKEMODELWITHRESPONSESTREAM = ::Set(::String){"ModelNotReadyException"}
    # Retrieve information about an asynchronous invocation.
    rest_operation get_async_invoke, "GetAsyncInvoke", ::AWS::BedrockRuntime::GetAsyncInvokeRequest, ::AWS::BedrockRuntime::GetAsyncInvokeResponse, "GET", "/async-invoke/{invocationArn}", path_shape: "GetAsyncInvokeRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists asynchronous invocations.
    rest_operation list_async_invokes, "ListAsyncInvokes", ::AWS::BedrockRuntime::ListAsyncInvokesRequest, ::AWS::BedrockRuntime::ListAsyncInvokesResponse, "GET", "/async-invoke",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Starts an asynchronous invocation.
    #
    # This operation requires permission for the `bedrock:InvokeModel`
    # action.
    #
    # **Important:**
    #
    # To deny all inference access to resources that you specify in the
    # modelId field, you need to deny access to the `bedrock:InvokeModel`
    # and `bedrock:InvokeModelWithResponseStream` actions. Doing this also
    # denies access to the resource through the Converse API actions
    # ([Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html)
    # and
    # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html)).
    # For more information see [Deny access for inference on specific
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/security_iam_id-based-policy-examples.html#security_iam_id-based-policy-examples-deny-inference).
    rest_operation start_async_invoke, "StartAsyncInvoke", ::AWS::BedrockRuntime::StartAsyncInvokeRequest, ::AWS::BedrockRuntime::StartAsyncInvokeResponse, "POST", "/async-invoke",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ServiceUnavailableException, ThrottlingException, ValidationException],
      idempotency_token: true

    # The action to apply a guardrail.
    #
    # For troubleshooting some of the common errors you might encounter when
    # using the `ApplyGuardrail` API, see [Troubleshooting Amazon Bedrock
    # API Error
    # Codes](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html)
    # in the Amazon Bedrock User Guide
    rest_operation apply_guardrail, "ApplyGuardrail", ::AWS::BedrockRuntime::ApplyGuardrailRequest, ::AWS::BedrockRuntime::ApplyGuardrailResponse, "POST", "/guardrail/{guardrailIdentifier}/version/{guardrailVersion}/apply", path_shape: "ApplyGuardrailRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Evaluates messages against inline guardrail checks. You specify the
    # check configurations directly in the request, and Amazon Bedrock
    # returns per-check results with severity or confidence scores.
    rest_operation invoke_guardrail_checks, "InvokeGuardrailChecks", ::AWS::BedrockRuntime::InvokeGuardrailChecksRequest, ::AWS::BedrockRuntime::InvokeGuardrailChecksResponse, "POST", "/guardrail-checks/invoke",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # Sends messages to the specified Amazon Bedrock model. `Converse`
    # provides a consistent interface that works with all models that
    # support messages. This allows you to write code once and use it with
    # different models. If a model has unique inference parameters, you can
    # also pass those unique parameters to the model.
    #
    # Data retention for this request depends on the applicable account or
    # project configuration and the model's data retention policy.
    #
    # You can submit a prompt by including it in the `messages` field,
    # specifying the `modelId` of a foundation model or inference profile to
    # run inference on it, and including any other fields that are relevant
    # to your use case.
    #
    # You can also submit a prompt from Prompt management by specifying the
    # ARN of the prompt version and including a map of variables to values
    # in the `promptVariables` field. You can append more messages to the
    # prompt by using the `messages` field. If you use a prompt from Prompt
    # management, you can't include the following fields in the request:
    # `additionalModelRequestFields`, `inferenceConfig`, `system`, or
    # `toolConfig`. Instead, these fields must be defined through Prompt
    # management. For more information, see [Use a prompt from Prompt
    # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-use.html).
    #
    # For information about the Converse API, see *Use the Converse API* in
    # the *Amazon Bedrock User Guide*. To use a guardrail, see *Use a
    # guardrail with the Converse API* in the *Amazon Bedrock User Guide*.
    # To use a tool with a model, see *Tool use (Function calling)* in the
    # *Amazon Bedrock User Guide*
    #
    # For example code, see *Converse API examples* in the *Amazon Bedrock
    # User Guide*.
    #
    # This operation requires permission for the `bedrock:InvokeModel`
    # action on both the inference target and the project. If you omit
    # `projectIdentifier` or specify `default`, this includes permission on
    # the default project for your account.
    #
    # **Important:**
    #
    # To deny all inference access to resources that you specify in the
    # modelId field, you need to deny access to the `bedrock:InvokeModel`
    # and `bedrock:InvokeModelWithResponseStream` actions. Doing this also
    # denies access to the resource through the base inference actions
    # ([InvokeModel](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_InvokeModel.html)
    # and
    # [InvokeModelWithResponseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_InvokeModelWithResponseStream.html)).
    # For more information see [Deny access for inference on specific
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/security_iam_id-based-policy-examples.html#security_iam_id-based-policy-examples-deny-inference).
    #
    # For troubleshooting some of the common errors you might encounter when
    # using the `Converse` API, see [Troubleshooting Amazon Bedrock API
    # Error
    # Codes](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html)
    # in the Amazon Bedrock User Guide
    rest_operation converse, "Converse", ::AWS::BedrockRuntime::ConverseRequest, ::AWS::BedrockRuntime::ConverseResponse, "POST", "/model/{modelId}/converse", path_shape: "ConverseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ModelErrorException, ModelNotReadyException, ModelTimeoutException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CONVERSE}

    # Sends messages to the specified Amazon Bedrock model and returns the
    # response in a stream. `ConverseStream` provides a consistent API that
    # works with all Amazon Bedrock models that support messages. This
    # allows you to write code once and use it with different models. Should
    # a model have unique inference parameters, you can also pass those
    # unique parameters to the model.
    #
    # To find out if a model supports streaming, call
    # [GetFoundationModel](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GetFoundationModel.html)
    # and check the `responseStreamingSupported` field in the response.
    #
    # **Note:**
    #
    # The CLI doesn't support streaming operations in Amazon Bedrock,
    # including `ConverseStream`.
    #
    # Data retention for this request depends on the applicable account or
    # project configuration and the model's data retention policy.
    #
    # You can submit a prompt by including it in the `messages` field,
    # specifying the `modelId` of a foundation model or inference profile to
    # run inference on it, and including any other fields that are relevant
    # to your use case.
    #
    # You can also submit a prompt from Prompt management by specifying the
    # ARN of the prompt version and including a map of variables to values
    # in the `promptVariables` field. You can append more messages to the
    # prompt by using the `messages` field. If you use a prompt from Prompt
    # management, you can't include the following fields in the request:
    # `additionalModelRequestFields`, `inferenceConfig`, `system`, or
    # `toolConfig`. Instead, these fields must be defined through Prompt
    # management. For more information, see [Use a prompt from Prompt
    # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-use.html).
    #
    # For information about the Converse API, see *Use the Converse API* in
    # the *Amazon Bedrock User Guide*. To use a guardrail, see *Use a
    # guardrail with the Converse API* in the *Amazon Bedrock User Guide*.
    # To use a tool with a model, see *Tool use (Function calling)* in the
    # *Amazon Bedrock User Guide*
    #
    # For example code, see *Conversation streaming example* in the *Amazon
    # Bedrock User Guide*.
    #
    # This operation requires permission for the
    # `bedrock:InvokeModelWithResponseStream` action on both the inference
    # target and the project. If you omit `projectIdentifier` or specify
    # `default`, this includes permission on the default project for your
    # account.
    #
    # **Important:**
    #
    # To deny all inference access to resources that you specify in the
    # modelId field, you need to deny access to the `bedrock:InvokeModel`
    # and `bedrock:InvokeModelWithResponseStream` actions. Doing this also
    # denies access to the resource through the base inference actions
    # ([InvokeModel](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_InvokeModel.html)
    # and
    # [InvokeModelWithResponseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_InvokeModelWithResponseStream.html)).
    # For more information see [Deny access for inference on specific
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/security_iam_id-based-policy-examples.html#security_iam_id-based-policy-examples-deny-inference).
    #
    # For troubleshooting some of the common errors you might encounter when
    # using the `ConverseStream` API, see [Troubleshooting Amazon Bedrock
    # API Error
    # Codes](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html)
    # in the Amazon Bedrock User Guide
    def converse_stream(input : ConverseStreamRequest, &__user_block : ::AWS::BedrockRuntime::ConverseStreamResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/model/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.model_id, "ConverseStreamRequest", "model_id"))), "/converse-stream"}.join("")
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "ConverseStream", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true, retryable_error_codes: RETRYABLE_ERRORS_CONVERSESTREAM), endpoint_params: ::AWS::BedrockRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "messageStart"
              ::AWS::BedrockRuntime::ConverseStreamOutput::Variants::MessageStart.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockRuntime::ConverseStreamOutput::Type?)
            when "contentBlockStart"
              ::AWS::BedrockRuntime::ConverseStreamOutput::Variants::ContentBlockStart.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockRuntime::ConverseStreamOutput::Type?)
            when "contentBlockDelta"
              ::AWS::BedrockRuntime::ConverseStreamOutput::Variants::ContentBlockDelta.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockRuntime::ConverseStreamOutput::Type?)
            when "contentBlockStop"
              ::AWS::BedrockRuntime::ConverseStreamOutput::Variants::ContentBlockStop.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockRuntime::ConverseStreamOutput::Type?)
            when "messageStop"
              ::AWS::BedrockRuntime::ConverseStreamOutput::Variants::MessageStop.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockRuntime::ConverseStreamOutput::Type?)
            when "metadata"
              ::AWS::BedrockRuntime::ConverseStreamOutput::Variants::Metadata.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockRuntime::ConverseStreamOutput::Type?)
            else ::AWS::BedrockRuntime::ConverseStreamOutput::Unknown.new.as(::AWS::BedrockRuntime::ConverseStreamOutput::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "modelStreamErrorException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::ModelStreamErrorException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "serviceUnavailableException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::ServiceUnavailableException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockRuntime::ConverseStreamOutput::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockRuntime::ConverseStreamResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"       then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"     then raise InternalServerException.from_response(__response, __err_body)
          when "ModelErrorException"         then raise ModelErrorException.from_response(__response, __err_body)
          when "ModelNotReadyException"      then raise ModelNotReadyException.from_response(__response, __err_body)
          when "ModelTimeoutException"       then raise ModelTimeoutException.from_response(__response, __err_body)
          when "ResourceNotFoundException"   then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceUnavailableException" then raise ServiceUnavailableException.from_response(__response, __err_body)
          when "ThrottlingException"         then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"         then raise ValidationException.from_response(__response, __err_body)
          else                                    raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:converse_stream, ::AWS::BedrockRuntime::ConverseStreamRequest, ::AWS::BedrockRuntime::ConverseStreamResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _converse_stream_request_parts(input : ConverseStreamRequest) : ::AWS::PreparedRequest(::AWS::BedrockRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/model/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.model_id, "ConverseStreamRequest", "model_id"))), "/converse-stream"}.join("")
      ::AWS::PreparedRequest(::AWS::BedrockRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ConverseStream",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockRuntime::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Invokes the specified Amazon Bedrock model to run inference using the
    # prompt and inference parameters provided in the request body. You use
    # model inference to generate text, images, and embeddings.
    #
    # For example code, see *Invoke model code examples* in the *Amazon
    # Bedrock User Guide*.
    #
    # This operation requires permission for the `bedrock:InvokeModel`
    # action on both the inference target and the project. If you omit
    # `projectIdentifier` or specify `default`, this includes permission on
    # the default project for your account.
    #
    # **Important:**
    #
    # To deny all inference access to resources that you specify in the
    # modelId field, you need to deny access to the `bedrock:InvokeModel`
    # and `bedrock:InvokeModelWithResponseStream` actions. Doing this also
    # denies access to the resource through the Converse API actions
    # ([Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html)
    # and
    # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html)).
    # For more information see [Deny access for inference on specific
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/security_iam_id-based-policy-examples.html#security_iam_id-based-policy-examples-deny-inference).
    #
    # For troubleshooting some of the common errors you might encounter when
    # using the `InvokeModel` API, see [Troubleshooting Amazon Bedrock API
    # Error
    # Codes](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html)
    # in the Amazon Bedrock User Guide
    rest_operation invoke_model, "InvokeModel", ::AWS::BedrockRuntime::InvokeModelRequest, ::AWS::BedrockRuntime::InvokeModelResponse, "POST", "/model/{modelId}/invoke", path_shape: "InvokeModelRequest", decode: :response,
      body: input.body, content_type: "application/octet-stream",
      errors: [AccessDeniedException, InternalServerException, ModelErrorException, ModelNotReadyException, ModelTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_INVOKEMODEL}

    # Invoke the specified Amazon Bedrock model to run inference using the
    # prompt and inference parameters provided in the request body. The
    # response is returned in a stream.
    #
    # To see if a model supports streaming, call
    # [GetFoundationModel](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GetFoundationModel.html)
    # and check the `responseStreamingSupported` field in the response.
    #
    # **Note:**
    #
    # The CLI doesn't support streaming operations in Amazon Bedrock,
    # including `InvokeModelWithResponseStream`.
    #
    # For example code, see *Invoke model with streaming code example* in
    # the *Amazon Bedrock User Guide*.
    #
    # This operation requires permission for the
    # `bedrock:InvokeModelWithResponseStream` action on both the inference
    # target and the project. If you omit `projectIdentifier` or specify
    # `default`, this includes permission on the default project for your
    # account.
    #
    # **Important:**
    #
    # To deny all inference access to resources that you specify in the
    # modelId field, you need to deny access to the `bedrock:InvokeModel`
    # and `bedrock:InvokeModelWithResponseStream` actions. Doing this also
    # denies access to the resource through the Converse API actions
    # ([Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html)
    # and
    # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html)).
    # For more information see [Deny access for inference on specific
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/security_iam_id-based-policy-examples.html#security_iam_id-based-policy-examples-deny-inference).
    #
    # For troubleshooting some of the common errors you might encounter when
    # using the `InvokeModelWithResponseStream` API, see [Troubleshooting
    # Amazon Bedrock API Error
    # Codes](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html)
    # in the Amazon Bedrock User Guide
    def invoke_model_with_response_stream(input : InvokeModelWithResponseStreamRequest, &__user_block : ::AWS::BedrockRuntime::InvokeModelWithResponseStreamResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/model/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.model_id, "InvokeModelWithResponseStreamRequest", "model_id"))), "/invoke-with-response-stream"}.join("")
      headers = input.make_headers
      body = input.body
      stream_exec("POST", path, "InvokeModelWithResponseStream", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true, retryable_error_codes: RETRYABLE_ERRORS_INVOKEMODELWITHRESPONSESTREAM), endpoint_params: ::AWS::BedrockRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "chunk"
              ::AWS::BedrockRuntime::ResponseStream::Variants::Chunk.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockRuntime::ResponseStream::Type?)
            else ::AWS::BedrockRuntime::ResponseStream::Unknown.new.as(::AWS::BedrockRuntime::ResponseStream::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "modelStreamErrorException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::ModelStreamErrorException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "modelTimeoutException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::ModelTimeoutException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "serviceUnavailableException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockRuntime::ServiceUnavailableException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockRuntime::ResponseStream::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockRuntime::InvokeModelWithResponseStreamResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ModelErrorException"           then raise ModelErrorException.from_response(__response, __err_body)
          when "ModelNotReadyException"        then raise ModelNotReadyException.from_response(__response, __err_body)
          when "ModelStreamErrorException"     then raise ModelStreamErrorException.from_response(__response, __err_body)
          when "ModelTimeoutException"         then raise ModelTimeoutException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ServiceUnavailableException"   then raise ServiceUnavailableException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_model_with_response_stream, ::AWS::BedrockRuntime::InvokeModelWithResponseStreamRequest, ::AWS::BedrockRuntime::InvokeModelWithResponseStreamResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_model_with_response_stream_request_parts(input : InvokeModelWithResponseStreamRequest) : ::AWS::PreparedRequest(::AWS::BedrockRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/model/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.model_id, "InvokeModelWithResponseStreamRequest", "model_id"))), "/invoke-with-response-stream"}.join("")
      ::AWS::PreparedRequest(::AWS::BedrockRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeModelWithResponseStream",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockRuntime::Client::EndpointParams.new,
        body: input.body,
        content_type: "application/octet-stream",
      )
    end

    # Returns the token count for a given inference request. This operation
    # helps you estimate token usage before sending requests to foundation
    # models by returning the token count that would be used if the same
    # input were sent to the model in an inference request.
    #
    # Token counting is model-specific because different models use
    # different tokenization strategies. The token count returned by this
    # operation will match the token count that would be charged if the same
    # input were sent to the model in an `InvokeModel` or `Converse`
    # request.
    #
    # You can use this operation to:
    #
    # - Estimate costs before sending inference requests.
    # - Optimize prompts to fit within token limits.
    # - Plan for token usage in your applications.
    #
    # This operation accepts the same input formats as `InvokeModel` and
    # `Converse`, allowing you to count tokens for both raw text inputs and
    # structured conversation formats.
    #
    # The following operations are related to `CountTokens`:
    #
    # - [InvokeModel](https://docs.aws.amazon.com/bedrock/latest/API/API_runtime_InvokeModel.html)
    #   - Sends inference requests to foundation models
    # - [Converse](https://docs.aws.amazon.com/bedrock/latest/API/API_runtime_Converse.html)
    #   - Sends conversation-based inference requests to foundation models
    rest_operation count_tokens, "CountTokens", ::AWS::BedrockRuntime::CountTokensRequest, ::AWS::BedrockRuntime::CountTokensResponse, "POST", "/model/{modelId}/count-tokens", path_shape: "CountTokensRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException]

    def list_async_invokes_pages(input : ListAsyncInvokesRequest) : ::Iterator(ListAsyncInvokesResponse)
      Paginators::ListAsyncInvokes.new(self, input)
    end

    define_kwargs_overload(:list_async_invokes_pages, ListAsyncInvokesRequest, ::Iterator(ListAsyncInvokesResponse))

    def list_async_invokes_each_item(input : ListAsyncInvokesRequest) : ::Iterator(AsyncInvokeSummary)
      list_async_invokes_pages(input).flat_map do |page|
        page.async_invoke_summaries || ::Array(AsyncInvokeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_async_invokes_each_item, ListAsyncInvokesRequest, ::Iterator(AsyncInvokeSummary))
    OPERATIONS = {
      {name: :get_async_invoke, input: GetAsyncInvokeRequest, output: GetAsyncInvokeResponse, kind: :request},
      {name: :list_async_invokes, input: ListAsyncInvokesRequest, output: ListAsyncInvokesResponse, kind: :request},
      {name: :start_async_invoke, input: StartAsyncInvokeRequest, output: StartAsyncInvokeResponse, kind: :request},
      {name: :apply_guardrail, input: ApplyGuardrailRequest, output: ApplyGuardrailResponse, kind: :request},
      {name: :invoke_guardrail_checks, input: InvokeGuardrailChecksRequest, output: InvokeGuardrailChecksResponse, kind: :request},
      {name: :converse, input: ConverseRequest, output: ConverseResponse, kind: :request},
      {name: :converse_stream, input: ConverseStreamRequest, output: ConverseStreamResponse, kind: :event_stream},
      {name: :invoke_model, input: InvokeModelRequest, output: InvokeModelResponse, kind: :request},
      {name: :invoke_model_with_response_stream, input: InvokeModelWithResponseStreamRequest, output: InvokeModelWithResponseStreamResponse, kind: :event_stream},
      {name: :count_tokens, input: CountTokensRequest, output: CountTokensResponse, kind: :request},
    }
  end
end
