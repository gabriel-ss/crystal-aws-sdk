require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SageMakerInferenceRouterRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("inferencerouter-runtime.sagemaker", config, signing_name: "sagemaker", sdk_id: "SageMaker Inference Router Runtime")
    end

    private RETRYABLE_ERRORS_INVOKEINFERENCEROUTER       = ::Set(::String){"ModelNotReadyException", "RequestTimeoutException", "ThrottlingException"}
    private THROTTLING_ERRORS_INVOKEINFERENCEROUTER      = ::Set(::String){"ModelNotReadyException", "ThrottlingException"}
    private RETRYABLE_ERRORS_INVOKEINFERENCEROUTERASYNC  = ::Set(::String){"RequestTimeoutException", "ThrottlingException"}
    private THROTTLING_ERRORS_INVOKEINFERENCEROUTERASYNC = ::Set(::String){"ThrottlingException"}
    # Sends a real-time inference request to an inference router. In the
    # request, you name the routing target, and the router sends the request
    # to one of the routing target's destinations. The response includes the
    # destination that served the request and the reason that the router
    # chose it.
    #
    # The following limits apply:
    #
    # - The maximum request payload is 6 MB. A request with a larger body
    #   fails with HTTP status code 413.
    # - Your model has up to 60 seconds for each attempt, the same limit as
    #   `InvokeEndpoint`. If your account has a higher model execution
    #   timeout for `InvokeEndpoint`, it doesn't apply through an inference
    #   router. For models that take longer, use
    #   `InvokeInferenceRouterAsync`.
    #
    # If a destination returns an error that the router can retry, such as a
    # throttling error, before your model produces a response, the router
    # retries the request once on another destination. A request that times
    # out on a destination isn't retried. Because a request can make two
    # attempts, set your client read timeout to at least 170 seconds.
    #
    # The caller needs permission to invoke the inference router and every
    # destination of the routing target. For information about permissions,
    # see [Route requests across Regions with inference
    # routers](https://docs.aws.amazon.com/sagemaker/latest/dg/inference-router.html).
    rest_operation invoke_inference_router, "InvokeInferenceRouter", ::AWS::SageMakerInferenceRouterRuntime::InvokeInferenceRouterRequest, ::AWS::SageMakerInferenceRouterRuntime::InvokeInferenceRouterResponse, "POST", "/inference-routers/{InferenceRouterName}/invocations", path_shape: "InvokeInferenceRouterInput", decode: :response,
      body: input.body, content_type: "application/octet-stream",
      errors: [AccessDeniedException, InternalDependencyException, InternalFailure, ModelError, ModelNotReadyException, RequestTimeoutException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_INVOKEINFERENCEROUTER, throttling_error_codes: THROTTLING_ERRORS_INVOKEINFERENCEROUTER}

    # Submits an asynchronous inference request to an inference router.
    # Before you call this operation, upload the input data to Amazon S3 in
    # the router's Amazon Web Services Region. The router returns as soon as
    # it accepts the request, and sends the request to one of the
    # destinations of the routing target. The destination reads the input
    # from Amazon S3, and the inference response is written to the Amazon S3
    # output path that the routing target specifies.
    #
    # If a destination doesn't start the request within the routing target's
    # `MaxTimeInBacklogSeconds`, the router moves the request to another
    # destination. After your model starts processing the request, the
    # request doesn't move. If no destination can take the request before
    # `RequestTTLSeconds` runs out, or every destination has been tried, the
    # router writes a failure object to the `FailureLocation` and publishes
    # a notification to the routing target's error topic, if one is
    # configured.
    #
    # For information about the permissions that the caller and each
    # destination need, see [Send asynchronous requests through an inference
    # router](https://docs.aws.amazon.com/sagemaker/latest/dg/inference-router-async.html).
    rest_operation invoke_inference_router_async, "InvokeInferenceRouterAsync", ::AWS::SageMakerInferenceRouterRuntime::InvokeInferenceRouterAsyncRequest, ::AWS::SageMakerInferenceRouterRuntime::InvokeInferenceRouterAsyncResponse, "POST", "/inference-routers/{InferenceRouterName}/async-invocations", path_shape: "InvokeInferenceRouterAsyncInput", decode: :response,
      errors: [AccessDeniedException, InternalFailure, RequestTimeoutException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_INVOKEINFERENCEROUTERASYNC, throttling_error_codes: THROTTLING_ERRORS_INVOKEINFERENCEROUTERASYNC}

    OPERATIONS = {
      {name: :invoke_inference_router, input: InvokeInferenceRouterRequest, output: InvokeInferenceRouterResponse, kind: :request},
      {name: :invoke_inference_router_async, input: InvokeInferenceRouterAsyncRequest, output: InvokeInferenceRouterAsyncResponse, kind: :request},
    }
  end
end
