require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SageMakerGatewayRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("gateway-runtime.sagemaker", config, signing_name: "sagemaker", sdk_id: "SageMaker Gateway Runtime")
    end

    private RETRYABLE_ERRORS_INVOKEGLOBALINFERENCEGATEWAY                    = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_INVOKEGLOBALINFERENCEGATEWAY                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_INVOKEGLOBALINFERENCEGATEWAYWITHRESPONSESTREAM  = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_INVOKEGLOBALINFERENCEGATEWAYWITHRESPONSESTREAM = ::Set(::String){"ThrottlingException"}
    # Buffered (non-streaming) inference. Returns the full OpenAI completion
    # body.
    #
    # Errors carry their origin in the `Message` prefix. Every typed error's
    # text is in the `Message` member (JSON key `Message`), and starts with
    # one of these prefixes:
    #
    # * `Global Inference Gateway: ` -- the gateway rejected or failed the
    # request itself: validation, authorization, throttling, routing (the
    # gateway or model was not found, or no capacity is available), a
    # gateway limit or time limit, or failing to reach the inference gateway
    # (`Global Inference Gateway: could not reach the inference gateway: `,
    # or `Global Inference Gateway: timed out waiting for the inference
    # gateway`). This includes the 400 for an invalid request and the 413
    # for a request body that is too large. * `inference gateway: ` -- the
    # inference gateway serving the model returned an error status. The
    # message gives that status code and up to 256 bytes of its error
    # message, for example `inference gateway: 503 `. A BadGatewayException
    # can instead read `inference gateway: response ended unexpectedly`,
    # with no status, when the inference gateway's connection failed while
    # it was sending the response. * `inference gateway (): ` -- the same,
    # when the inference gateway reports which of its components produced
    # the error, for example `inference gateway (model server): 502 `. The
    # component is one of: * `config` -- the inference gateway's
    # configuration and proxy layer. * `scheduler` -- the inference
    # gateway's request scheduler. * `model selector` -- the inference
    # gateway's model selector. * `model server` -- the model server.
    #
    # Every error status the inference gateway returns is a typed error,
    # chosen by that status:
    #
    # * 400 and any other 4xx not listed here -- a 400 validation error. *
    # 401 and 403 -- AccessDeniedException (403). * 404 --
    # ResourceNotFoundException. * 408 -- GatewayTimeoutException (504). *
    # 429 -- ThrottlingException, with the `Retry-After` header. * 502, and
    # 500, 503 or any other 5xx not listed here -- BadGatewayException
    # (502). A 500 or 503 from the inference gateway comes after the request
    # was dispatched, so it is not modeled as retryable, and the gateway may
    # already have tried another inference gateway. Standard SDK retry modes
    # may still retry a 5xx status; set max attempts to 1 if a repeated
    # inference is unacceptable. * 504 -- GatewayTimeoutException.
    rest_operation invoke_global_inference_gateway, "InvokeGlobalInferenceGateway", ::AWS::SageMakerGatewayRuntime::InvokeGlobalInferenceGatewayRequest, ::AWS::SageMakerGatewayRuntime::InvokeGlobalInferenceGatewayResponse, "POST", "/global-inference-gateway/{GatewayId}/invocations", path_shape: "InvokeGlobalInferenceGatewayInput", decode: :response,
      body: input.body, content_type: "application/json",
      errors: [AccessDeniedException, BadGatewayException, GatewayTimeoutException, InternalServerException, PayloadTooLargeException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_INVOKEGLOBALINFERENCEGATEWAY, throttling_error_codes: THROTTLING_ERRORS_INVOKEGLOBALINFERENCEGATEWAY}

    # Streaming inference. Returns an AWS event stream of PayloadPart events
    # that carry the model server's server-sent event (SSE) bytes, so SDKs
    # decode the stream into events for you.
    #
    # The errors listed for this operation, other than ModelStreamError and
    # InternalStreamFailure, are returned before the response starts (before
    # the 200 status), so they end the request, not the stream. None of them
    # can occur after the 200. ModelStreamError and InternalStreamFailure
    # appear only as events in the stream, after the 200. Once the 200 is
    # sent, the stream carries the response as PayloadPart events. If
    # reading the inference gateway's response fails, the stream carries one
    # InternalStreamFailure event and then ends. ModelStreamError is
    # reserved and is not currently sent.
    #
    # Errors carry their origin in the `Message` prefix. Every typed error's
    # text is in the `Message` member (JSON key `Message`), and starts with
    # one of these prefixes:
    #
    # * `Global Inference Gateway: ` -- the gateway rejected or failed the
    # request itself: validation, authorization, throttling, routing (the
    # gateway or model was not found, or no capacity is available), a
    # gateway limit or time limit, or failing to reach the inference gateway
    # (`Global Inference Gateway: could not reach the inference gateway: `,
    # or `Global Inference Gateway: timed out waiting for the inference
    # gateway`). This includes the 400 for an invalid request and the 413
    # for a request body that is too large. * `inference gateway: ` -- the
    # inference gateway serving the model returned an error status. The
    # message gives that status code and up to 256 bytes of its error
    # message, for example `inference gateway: 503 `. * `inference gateway
    # (): ` -- the same, when the inference gateway reports which of its
    # components produced the error, for example `inference gateway (model
    # server): 502 `. The component is one of: * `config` -- the inference
    # gateway's configuration and proxy layer. * `scheduler` -- the
    # inference gateway's request scheduler. * `model selector` -- the
    # inference gateway's model selector. * `model server` -- the model
    # server.
    #
    # An InternalStreamFailure event's `Message` uses the same prefixes,
    # with the same text the buffered operation uses for the same failure.
    # Its `inference gateway: ` message carries no status: `inference
    # gateway: response ended unexpectedly` when the inference gateway's
    # connection failed while it was sending the response.
    #
    # Every error status the inference gateway returns before the 200 is a
    # typed error, chosen by that status as for
    # InvokeGlobalInferenceGateway:
    #
    # * 400 and any other 4xx not listed here -- a 400 validation error. *
    # 401 and 403 -- AccessDeniedException (403). * 404 --
    # ResourceNotFoundException. * 408 -- GatewayTimeoutException (504). *
    # 429 -- ThrottlingException, with the `Retry-After` header. * 502, and
    # 500, 503 or any other 5xx not listed here -- BadGatewayException
    # (502). A 500 or 503 from the inference gateway comes after the request
    # was dispatched, so it is not modeled as retryable, and the gateway may
    # already have tried another inference gateway. Standard SDK retry modes
    # may still retry a 5xx status; set max attempts to 1 if a repeated
    # inference is unacceptable. * 504 -- GatewayTimeoutException.
    def invoke_global_inference_gateway_with_response_stream(input : InvokeGlobalInferenceGatewayWithResponseStreamRequest, &__user_block : ::AWS::SageMakerGatewayRuntime::InvokeGlobalInferenceGatewayWithResponseStreamResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/global-inference-gateway/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.gateway_id, "InvokeGlobalInferenceGatewayWithResponseStreamInput", "gateway_id"))), "/invocations-response-stream"}.join("")
      headers = input.make_headers
      body = input.body
      stream_exec("POST", path, "InvokeGlobalInferenceGatewayWithResponseStream", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true, retryable_error_codes: RETRYABLE_ERRORS_INVOKEGLOBALINFERENCEGATEWAYWITHRESPONSESTREAM, throttling_error_codes: THROTTLING_ERRORS_INVOKEGLOBALINFERENCEGATEWAYWITHRESPONSESTREAM), endpoint_params: ::AWS::SageMakerGatewayRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::SageMakerGatewayRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "PayloadPart"
              ::AWS::SageMakerGatewayRuntime::ResponseStream::Variants::PayloadPart.new(::AWS::SageMakerGatewayRuntime::PayloadPart.new(bytes: __payload)).as(::AWS::SageMakerGatewayRuntime::ResponseStream::Type?)
            else ::AWS::SageMakerGatewayRuntime::ResponseStream::Unknown.new.as(::AWS::SageMakerGatewayRuntime::ResponseStream::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "ModelStreamError"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::SageMakerGatewayRuntime::ModelStreamError.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "InternalStreamFailure"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::SageMakerGatewayRuntime::InternalStreamFailure.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::SageMakerGatewayRuntime::ResponseStream::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::SageMakerGatewayRuntime::InvokeGlobalInferenceGatewayWithResponseStreamResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"       then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"         then raise BadGatewayException.from_response(__response, __err_body)
          when "GatewayTimeoutException"     then raise GatewayTimeoutException.from_response(__response, __err_body)
          when "InternalServerException"     then raise InternalServerException.from_response(__response, __err_body)
          when "InternalStreamFailure"       then raise InternalStreamFailure.from_response(__response, __err_body)
          when "ModelStreamError"            then raise ModelStreamError.from_response(__response, __err_body)
          when "PayloadTooLargeException"    then raise PayloadTooLargeException.from_response(__response, __err_body)
          when "ResourceNotFoundException"   then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceUnavailableException" then raise ServiceUnavailableException.from_response(__response, __err_body)
          when "ThrottlingException"         then raise ThrottlingException.from_response(__response, __err_body)
          else                                    raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_global_inference_gateway_with_response_stream, ::AWS::SageMakerGatewayRuntime::InvokeGlobalInferenceGatewayWithResponseStreamRequest, ::AWS::SageMakerGatewayRuntime::InvokeGlobalInferenceGatewayWithResponseStreamResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_global_inference_gateway_with_response_stream_request_parts(input : InvokeGlobalInferenceGatewayWithResponseStreamRequest) : ::AWS::PreparedRequest(::AWS::SageMakerGatewayRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/global-inference-gateway/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.gateway_id, "InvokeGlobalInferenceGatewayWithResponseStreamInput", "gateway_id"))), "/invocations-response-stream"}.join("")
      ::AWS::PreparedRequest(::AWS::SageMakerGatewayRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeGlobalInferenceGatewayWithResponseStream",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::SageMakerGatewayRuntime::Client::EndpointParams.new,
        body: input.body,
        content_type: "application/json",
      )
    end

    OPERATIONS = {
      {name: :invoke_global_inference_gateway, input: InvokeGlobalInferenceGatewayRequest, output: InvokeGlobalInferenceGatewayResponse, kind: :request},
      {name: :invoke_global_inference_gateway_with_response_stream, input: InvokeGlobalInferenceGatewayWithResponseStreamRequest, output: InvokeGlobalInferenceGatewayWithResponseStreamResponse, kind: :event_stream},
    }
  end
end
