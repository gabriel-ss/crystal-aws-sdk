require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SageMakerRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("runtime.sagemaker", config, signing_name: "sagemaker", sdk_id: "SageMaker Runtime")
    end

    # After you deploy a model into production using Amazon SageMaker AI
    # hosting services, your client applications use this API to get
    # inferences from the model hosted at the specified endpoint.
    #
    # For an overview of Amazon SageMaker AI, see [How It
    # Works](https://docs.aws.amazon.com/sagemaker/latest/dg/how-it-works.html).
    #
    # Amazon SageMaker AI strips all POST headers except those supported by
    # the API. Amazon SageMaker AI might add additional headers. You should
    # not rely on the behavior of headers outside those enumerated in the
    # request syntax.
    #
    # Calls to `InvokeEndpoint` are authenticated by using Amazon Web
    # Services Signature Version 4. For information, see [Authenticating
    # Requests (Amazon Web Services Signature Version
    # 4)](https://docs.aws.amazon.com/AmazonS3/latest/API/sig-v4-authenticating-requests.html)
    # in the *Amazon S3 API Reference*.
    #
    # A customer's model containers must respond to requests within 60
    # seconds. The model itself can have a maximum processing time of 60
    # seconds before responding to invocations. If your model is going to
    # take 50-60 seconds of processing time, the SDK socket timeout should
    # be set to be 70 seconds.
    #
    # **Note:**
    #
    # Endpoints are scoped to an individual account, and are not public. The
    # URL does not contain the account ID, but Amazon SageMaker AI
    # determines the account ID from the authentication token that is
    # supplied by the caller.
    rest_operation invoke_endpoint, "InvokeEndpoint", ::AWS::SageMakerRuntime::InvokeEndpointRequest, ::AWS::SageMakerRuntime::InvokeEndpointResponse, "POST", "/endpoints/{EndpointName}/invocations", path_shape: "InvokeEndpointInput", decode: :response,
      body: input.body, content_type: "application/octet-stream",
      errors: [InternalDependencyException, InternalFailure, ModelError, ModelNotReadyException, ServiceUnavailable, ValidationError],
      traits: {response_contains_sensitive: true}

    # After you deploy a model into production using Amazon SageMaker AI
    # hosting services, your client applications use this API to get
    # inferences from the model hosted at the specified endpoint in an
    # asynchronous manner.
    #
    # Inference requests sent to this API are enqueued for asynchronous
    # processing. The processing of the inference request may or may not
    # complete before you receive a response from this API. The response
    # from this API will not contain the result of the inference request but
    # contain information about where you can locate it.
    #
    # Amazon SageMaker AI strips all POST headers except those supported by
    # the API. Amazon SageMaker AI might add additional headers. You should
    # not rely on the behavior of headers outside those enumerated in the
    # request syntax.
    #
    # Calls to `InvokeEndpointAsync` are authenticated by using Amazon Web
    # Services Signature Version 4. For information, see [Authenticating
    # Requests (Amazon Web Services Signature Version
    # 4)](https://docs.aws.amazon.com/AmazonS3/latest/API/sig-v4-authenticating-requests.html)
    # in the *Amazon S3 API Reference*.
    rest_operation invoke_endpoint_async, "InvokeEndpointAsync", ::AWS::SageMakerRuntime::InvokeEndpointAsyncRequest, ::AWS::SageMakerRuntime::InvokeEndpointAsyncResponse, "POST", "/endpoints/{EndpointName}/async-invocations", path_shape: "InvokeEndpointAsyncInput", decode: :response,
      body: input.body, content_type: "application/octet-stream",
      errors: [InternalFailure, ServiceUnavailable, ValidationError]

    # Invokes a model at the specified endpoint to return the inference
    # response as a stream. The inference stream provides the response
    # payload incrementally as a series of parts. Before you can get an
    # inference stream, you must have access to a model that's deployed
    # using Amazon SageMaker AI hosting services, and the container for that
    # model must support inference streaming.
    #
    # For more information that can help you use this API, see the following
    # sections in the *Amazon SageMaker AI Developer Guide*:
    #
    # - For information about how to add streaming support to a model, see
    #   [How Containers Serve
    #   Requests](https://docs.aws.amazon.com/sagemaker/latest/dg/your-algorithms-inference-code.html#your-algorithms-inference-code-how-containe-serves-requests).
    # - For information about how to process the streaming response, see
    #   [Invoke real-time
    #   endpoints](https://docs.aws.amazon.com/sagemaker/latest/dg/realtime-endpoints-test-endpoints.html).
    #
    # Before you can use this operation, your IAM permissions must allow the
    # `sagemaker:InvokeEndpoint` action. For more information about Amazon
    # SageMaker AI actions for IAM policies, see [Actions, resources, and
    # condition keys for Amazon SageMaker
    # AI](https://docs.aws.amazon.com/service-authorization/latest/reference/list_amazonsagemaker.html)
    # in the *IAM Service Authorization Reference*.
    #
    # Amazon SageMaker AI strips all POST headers except those supported by
    # the API. Amazon SageMaker AI might add additional headers. You should
    # not rely on the behavior of headers outside those enumerated in the
    # request syntax.
    #
    # Calls to `InvokeEndpointWithResponseStream` are authenticated by using
    # Amazon Web Services Signature Version 4. For information, see
    # [Authenticating Requests (Amazon Web Services Signature Version
    # 4)](https://docs.aws.amazon.com/AmazonS3/latest/API/sig-v4-authenticating-requests.html)
    # in the *Amazon S3 API Reference*.
    def invoke_endpoint_with_response_stream(input : InvokeEndpointWithResponseStreamRequest, &__user_block : ::AWS::SageMakerRuntime::InvokeEndpointWithResponseStreamResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/endpoints/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.endpoint_name, "InvokeEndpointWithResponseStreamInput", "endpoint_name"))), "/invocations-response-stream"}.join("")
      headers = input.make_headers
      body = input.body
      stream_exec("POST", path, "InvokeEndpointWithResponseStream", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true), endpoint_params: ::AWS::SageMakerRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::SageMakerRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "PayloadPart"
              ::AWS::SageMakerRuntime::ResponseStream::Variants::PayloadPart.new(::AWS::SageMakerRuntime::PayloadPart.new(bytes: __payload)).as(::AWS::SageMakerRuntime::ResponseStream::Type?)
            else ::AWS::SageMakerRuntime::ResponseStream::Unknown.new.as(::AWS::SageMakerRuntime::ResponseStream::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "ModelStreamError"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::SageMakerRuntime::ModelStreamError.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "InternalStreamFailure"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::SageMakerRuntime::InternalStreamFailure.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::SageMakerRuntime::ResponseStream::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::SageMakerRuntime::InvokeEndpointWithResponseStreamResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "InternalFailure"       then raise InternalFailure.from_response(__response, __err_body)
          when "InternalStreamFailure" then raise InternalStreamFailure.from_response(__response, __err_body)
          when "ModelError"            then raise ModelError.from_response(__response, __err_body)
          when "ModelStreamError"      then raise ModelStreamError.from_response(__response, __err_body)
          when "ServiceUnavailable"    then raise ServiceUnavailable.from_response(__response, __err_body)
          when "ValidationError"       then raise ValidationError.from_response(__response, __err_body)
          else                              raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_endpoint_with_response_stream, ::AWS::SageMakerRuntime::InvokeEndpointWithResponseStreamRequest, ::AWS::SageMakerRuntime::InvokeEndpointWithResponseStreamResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_endpoint_with_response_stream_request_parts(input : InvokeEndpointWithResponseStreamRequest) : ::AWS::PreparedRequest(::AWS::SageMakerRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/endpoints/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.endpoint_name, "InvokeEndpointWithResponseStreamInput", "endpoint_name"))), "/invocations-response-stream"}.join("")
      ::AWS::PreparedRequest(::AWS::SageMakerRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeEndpointWithResponseStream",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::SageMakerRuntime::Client::EndpointParams.new,
        body: input.body,
        content_type: "application/octet-stream",
      )
    end

    OPERATIONS = {
      {name: :invoke_endpoint, input: InvokeEndpointRequest, output: InvokeEndpointResponse, kind: :request},
      {name: :invoke_endpoint_async, input: InvokeEndpointAsyncRequest, output: InvokeEndpointAsyncResponse, kind: :request},
      {name: :invoke_endpoint_with_response_stream, input: InvokeEndpointWithResponseStreamRequest, output: InvokeEndpointWithResponseStreamResponse, kind: :event_stream},
    }
  end
end
