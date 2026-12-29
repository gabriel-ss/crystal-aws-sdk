require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SageMakerInferenceRouterRuntime
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have permission to perform this action. Check that the caller
  # is allowed to invoke the inference router and every destination of the
  # routing target.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalDependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because of an error in an internal dependency. Retry
  # the request with exponential backoff.
  class InternalDependencyException < ServiceError
    json_error InternalDependencyExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalFailurePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal error occurred. Retry the request with exponential backoff.
  # The Amazon Web Services SDKs and the Amazon Web Services CLI do this by
  # default.
  class InternalFailure < ServiceError
    json_error InternalFailurePayload, message: message, message_key: "Message"
  end

  class InvokeInferenceRouterAsyncRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the inference router to invoke.
    member inference_router_name : ::String, "InferenceRouterName", ignore_serialize: true, required: true, http: {location: :label, wire: "InferenceRouterName"}

    # **Required.**
    # The name of the routing target in the inference router. The routing
    # target must be configured for asynchronous inference.
    member routing_target_name : ::String, "RoutingTargetName", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-SageMaker-Routing-Target-Name"}

    # The MIME type of the input data in Amazon S3. The router passes it to
    # the destination.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Content-Type"}

    # The MIME type that you want for the inference response. The router
    # passes it to the destination.
    member accept : ::String, "Accept", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Accept"}

    # Provides additional information about the inference request. The value
    # is an opaque string that the router passes, unchanged, to the model
    # container of the destination that serves the request. The value can
    # contain up to 1,024 visible US-ASCII characters.
    member custom_attributes : ::String, "CustomAttributes", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Custom-Attributes"}

    # An identifier for the inference request. If you don't provide one,
    # SageMaker AI generates one and returns it in the response.
    member inference_id : ::String, "InferenceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Inference-Id"}

    # **Required.**
    # The Amazon S3 URI of the object that contains the input data for the
    # inference. The bucket must be in the inference router's Amazon Web
    # Services Region and owned by the router's account. The destination
    # endpoint's execution role reads the object, and the destination's
    # asynchronous inference limits apply to it.
    member input_location : ::String, "InputLocation", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-SageMaker-InputLocation"}

    # The path extension that is appended to the routing target's Amazon S3
    # output path where the inference response is stored.
    member s3_output_path_extension : ::String, "S3OutputPathExtension", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-S3OutputPathExtension"}

    # The file name of the inference response stored in Amazon S3. If you
    # don't provide one, SageMaker AI generates one.
    member filename : ::String, "Filename", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Filename"}

    # The time to live of the request, in seconds, measured from when the
    # router accepts it. If no destination starts the request in this time,
    # the request fails. The default is 21,600 seconds (6 hours).
    member request_ttl_seconds : ::Int32, "RequestTTLSeconds", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-RequestTTLSeconds"}

    # The maximum time, in seconds, that a destination can spend processing
    # the request before the request is marked as expired. The default is
    # 900 seconds (15 minutes).
    member invocation_timeout_seconds : ::Int32, "InvocationTimeoutSeconds", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-InvocationTimeoutSeconds"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inference_router_name="
      @inference_router_name.inspect(io)
      io << ", routing_target_name="
      @routing_target_name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", custom_attributes="
      io << "[REDACTED]"
      io << ", inference_id="
      @inference_id.inspect(io)
      io << ", input_location="
      @input_location.inspect(io)
      io << ", s3_output_path_extension="
      @s3_output_path_extension.inspect(io)
      io << ", filename="
      @filename.inspect(io)
      io << ", request_ttl_seconds="
      @request_ttl_seconds.inspect(io)
      io << ", invocation_timeout_seconds="
      @invocation_timeout_seconds.inspect(io)
      io << ">"
    end
  end

  class InvokeInferenceRouterAsyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the inference request. This is the `InferenceId`
    # that you provided, or the one that SageMaker AI generated.
    member inference_id : ::String, "InferenceId"

    # The Amazon S3 URI where the inference response is written. The
    # location doesn't change if the router moves the request to another
    # destination.
    member output_location : ::String, "OutputLocation", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-OutputLocation"}

    # The Amazon S3 URI where the failure details are written if the
    # inference fails.
    member failure_location : ::String, "FailureLocation", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-FailureLocation"}

    define_shape_methods
  end

  class InvokeInferenceRouterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the inference router to invoke.
    member inference_router_name : ::String, "InferenceRouterName", ignore_serialize: true, required: true, http: {location: :label, wire: "InferenceRouterName"}

    # **Required.**
    # The name of the routing target in the inference router. The routing
    # target lists the destinations that can serve the request.
    member routing_target_name : ::String, "RoutingTargetName", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-SageMaker-Routing-Target-Name"}

    # The MIME type of the input data in the request body. The router passes
    # it to the destination.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The MIME type that you want for the inference response. The router
    # passes it to the destination.
    member accept : ::String, "Accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    # An identifier for the inference request. The router passes it to the
    # destination.
    member inference_id : ::String, "InferenceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Inference-Id"}

    # An optional, stable identifier that serves as a routing hint for
    # prefix-aware routing. The router passes it to the destination that
    # serves the request. Within that destination, requests with the same
    # prefix and the same identifier go to the same instance. If requests
    # from different applications might have the same prompt prefix, set a
    # different identifier for each application to differentiate their
    # routing decisions.
    #
    # Applies only to destination endpoints configured with a
    # `RoutingStrategy` of `PREFIX_AWARE`.
    member prefix_aware_id : ::String, "PrefixAwareId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Prefix-Aware-Id"}

    # Provides additional information about the inference request. The value
    # is an opaque string that the router passes, unchanged, to the model
    # container of the destination that serves the request. The value can
    # contain up to 1,024 visible US-ASCII characters.
    member custom_attributes : ::String, "CustomAttributes", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Custom-Attributes"}

    # **Required.**
    # The input data for the inference, in the format that your model
    # expects. The body can't be empty.
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inference_router_name="
      @inference_router_name.inspect(io)
      io << ", routing_target_name="
      @routing_target_name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", inference_id="
      @inference_id.inspect(io)
      io << ", prefix_aware_id="
      @prefix_aware_id.inspect(io)
      io << ", custom_attributes="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class InvokeInferenceRouterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The inference that the model returned.
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The MIME type of the inference returned in the response body.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The Amazon Resource Name (ARN) of the endpoint or inference component
    # that served the request.
    member invoked_routed_resource_arn : ::String, "InvokedRoutedResourceArn", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Invoked-Routed-Resource-Arn"}

    # The reason that the router chose the destination that served the
    # request. Possible values:
    #
    # - `local-preferred` – The destination is a healthy destination in
    #   the router's Region.
    # - `capacity-available` – No destination in the router's Region could
    #   take the request, and two or more destinations in other Regions
    #   could.
    # - `only-healthy` – No destination in the router's Region could take
    #   the request, and exactly one destination in another Region could.
    # - `failover` – The router moved the request away from destinations
    #   in its Region because they were overloaded or returning errors. You
    #   also see this value when the router can't assess destination health,
    #   and when no destination is healthy and the router tries one anyway.
    member routing_reason : ::String, "RoutingReason", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Invoked-Routing-Reason"}

    # The production variant of the destination endpoint that served the
    # request.
    member invoked_production_variant : ::String, "InvokedProductionVariant", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Invoked-Production-Variant"}

    # Provides additional information in the response about the inference.
    # This is the value that the model container of the destination
    # returned, unchanged.
    member custom_attributes : ::String, "CustomAttributes", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Custom-Attributes"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", invoked_routed_resource_arn="
      @invoked_routed_resource_arn.inspect(io)
      io << ", routing_reason="
      @routing_reason.inspect(io)
      io << ", invoked_production_variant="
      @invoked_production_variant.inspect(io)
      io << ", custom_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ModelErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the error.
    member message : ::String, "Message"

    # The HTTP status code that the model container returned.
    member original_status_code : ::Int32, "OriginalStatusCode"

    # The error message that the model container returned.
    member original_message : ::String, "OriginalMessage"

    # The Amazon Resource Name (ARN) of the Amazon CloudWatch log stream for
    # the destination that served the request.
    member log_stream_arn : ::String, "LogStreamArn"

    define_shape_methods
  end

  # The model in the destination that served the request returned an error.
  # Check `OriginalStatusCode`, `OriginalMessage`, and the destination's
  # logs in Amazon CloudWatch.
  class ModelError < ServiceError
    json_error ModelErrorPayload, message: message, message_key: "Message"
  end

  struct ModelNotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The destination isn't ready to serve the model, for example because an
  # inference component has no copies. Retry the request later.
  class ModelNotReadyException < ServiceError
    json_error ModelNotReadyExceptionPayload, message: message, message_key: "Message"
  end

  struct RequestTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The inference router didn't receive the complete request within 300
  # seconds of accepting it, for example because of a very slow upload.
  # Retry the request.
  class RequestTimeoutException < ServiceError
    json_error RequestTimeoutExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is temporarily unavailable. For example, no destination of
  # the routing target could serve the request, or a destination didn't
  # respond. Retry the request with exponential backoff. The Amazon Web
  # Services SDKs and the Amazon Web Services CLI do this by default.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied because you exceeded the request rate for the
  # inference router, or because a destination throttled the request. Retry
  # the request with exponential backoff.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request isn't valid. Check the inference router name, the routing
  # target name, and the request parameters, and then try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
