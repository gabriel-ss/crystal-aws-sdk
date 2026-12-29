require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SageMakerRuntime
  struct InternalDependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your request caused an exception with an internal dependency. Contact
  # customer support.
  class InternalDependencyException < ServiceError
    json_error InternalDependencyExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalFailurePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal failure occurred.
  class InternalFailure < ServiceError
    json_error InternalFailurePayload, message: message, message_key: "Message"
  end

  struct InternalStreamFailurePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The stream processing failed because of an unknown error, exception or
  # failure. Try your request again.
  class InternalStreamFailure < ServiceError
    json_error InternalStreamFailurePayload, message: message, message_key: "Message"
  end

  class InvokeEndpointAsyncRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the endpoint that you specified when you created the
    # endpoint using the
    # [CreateEndpoint](https://docs.aws.amazon.com/sagemaker/latest/dg/API_CreateEndpoint.html)
    # API.
    member endpoint_name : ::String, "EndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointName"}

    # The MIME type of the input data in the request body.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Content-Type"}

    # The desired MIME type of the inference response from the model
    # container.
    member accept : ::String, "Accept", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Accept"}

    # Provides additional information about a request for an inference
    # submitted to a model hosted at an Amazon SageMaker AI endpoint. The
    # information is an opaque value that is forwarded verbatim. You could
    # use this value, for example, to provide an ID that you can use to
    # track a request or to provide other metadata that a service endpoint
    # was programmed to process. The value must consist of no more than 1024
    # visible US-ASCII characters as specified in [Section 3.3.6. Field
    # Value
    # Components](https://datatracker.ietf.org/doc/html/rfc7230#section-3.2.6)
    # of the Hypertext Transfer Protocol (HTTP/1.1).
    #
    # The code in your model is responsible for setting or updating any
    # custom attributes in the response. If your code does not set this
    # value in the response, an empty value is returned. For example, if a
    # custom attribute represents the trace ID, your model can prepend the
    # custom attribute with `Trace ID:` in your post-processing function.
    #
    # This feature is currently supported in the Amazon Web Services SDKs
    # but not in the Amazon SageMaker AI Python SDK.
    member custom_attributes : ::String, "CustomAttributes", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Custom-Attributes"}

    # The identifier for the inference request. Amazon SageMaker AI will
    # generate an identifier for you if none is specified.
    member inference_id : ::String, "InferenceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Inference-Id"}

    # The Amazon S3 URI where the inference request payload is stored.
    member input_location : ::String, "InputLocation", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-InputLocation"}

    # The path extension that is appended to the Amazon S3 output path where
    # the inference response payload is stored.
    member s3_output_path_extension : ::String, "S3OutputPathExtension", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-S3OutputPathExtension"}

    # The filename for the inference response payload stored in Amazon S3.
    # If not specified, Amazon SageMaker AI generates a filename based on
    # the inference ID.
    member filename : ::String, "Filename", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Filename"}

    # Maximum age in seconds a request can be in the queue before it is
    # marked as expired. The default is 6 hours, or 21,600 seconds.
    member request_ttl_seconds : ::Int32, "RequestTTLSeconds", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-RequestTTLSeconds"}

    # Maximum amount of time in seconds a request can be processed before it
    # is marked as expired. The default is 15 minutes, or 900 seconds.
    member invocation_timeout_seconds : ::Int32, "InvocationTimeoutSeconds", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-InvocationTimeoutSeconds"}

    # Provides inline input data for the inference request, in the format
    # specified in the `ContentType` request header. Use this parameter to
    # send the request payload directly in the API call instead of uploading
    # it to Amazon S3 and referencing it with `InputLocation`. The inline
    # payload can be up to 128,000 bytes.
    #
    # `Body` and `InputLocation` are mutually exclusive. Provide exactly one
    # of them.
    #
    # For information about the format of the request body, see [Common Data
    # Formats-Inference](https://docs.aws.amazon.com/sagemaker/latest/dg/cdf-inference.html).
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_name="
      @endpoint_name.inspect(io)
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
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class InvokeEndpointAsyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Identifier for an inference request. This will be the same as the
    # `InferenceId` specified in the input. Amazon SageMaker AI will
    # generate an identifier for you if you do not specify one.
    member inference_id : ::String, "InferenceId"

    # The Amazon S3 URI where the inference response payload is stored.
    member output_location : ::String, "OutputLocation", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-OutputLocation"}

    # The Amazon S3 URI where the inference failure response payload is
    # stored.
    member failure_location : ::String, "FailureLocation", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-FailureLocation"}

    define_shape_methods
  end

  class InvokeEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the endpoint that you specified when you created the
    # endpoint using the
    # [CreateEndpoint](https://docs.aws.amazon.com/sagemaker/latest/dg/API_CreateEndpoint.html)
    # API.
    member endpoint_name : ::String, "EndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointName"}

    # **Required.**
    # Provides input data, in the format specified in the `ContentType`
    # request header. Amazon SageMaker AI passes all of the data in the body
    # to the model.
    #
    # For information about the format of the request body, see [Common Data
    # Formats-Inference](https://docs.aws.amazon.com/sagemaker/latest/dg/cdf-inference.html).
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    # The MIME type of the input data in the request body.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The desired MIME type of the inference response from the model
    # container.
    member accept : ::String, "Accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    # Provides additional information about a request for an inference
    # submitted to a model hosted at an Amazon SageMaker AI endpoint. The
    # information is an opaque value that is forwarded verbatim. You could
    # use this value, for example, to provide an ID that you can use to
    # track a request or to provide other metadata that a service endpoint
    # was programmed to process. The value must consist of no more than 1024
    # visible US-ASCII characters as specified in [Section 3.3.6. Field
    # Value
    # Components](https://datatracker.ietf.org/doc/html/rfc7230#section-3.2.6)
    # of the Hypertext Transfer Protocol (HTTP/1.1).
    #
    # The code in your model is responsible for setting or updating any
    # custom attributes in the response. If your code does not set this
    # value in the response, an empty value is returned. For example, if a
    # custom attribute represents the trace ID, your model can prepend the
    # custom attribute with `Trace ID:` in your post-processing function.
    #
    # This feature is currently supported in the Amazon Web Services SDKs
    # but not in the Amazon SageMaker AI Python SDK.
    member custom_attributes : ::String, "CustomAttributes", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Custom-Attributes"}

    # The model to request for inference when invoking a multi-model
    # endpoint.
    member target_model : ::String, "TargetModel", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Target-Model"}

    # Specify the production variant to send the inference request to when
    # invoking an endpoint that is running two or more variants. Note that
    # this parameter overrides the default behavior for the endpoint, which
    # is to distribute the invocation traffic based on the variant weights.
    #
    # For information about how to use variant targeting to perform a/b
    # testing, see [Test models in
    # production](https://docs.aws.amazon.com/sagemaker/latest/dg/model-ab-testing.html)
    member target_variant : ::String, "TargetVariant", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Target-Variant"}

    # If the endpoint hosts multiple containers and is configured to use
    # direct invocation, this parameter specifies the host name of the
    # container to invoke.
    member target_container_hostname : ::String, "TargetContainerHostname", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Target-Container-Hostname"}

    # If you provide a value, it is added to the captured data when you
    # enable data capture on the endpoint. For information about data
    # capture, see [Capture
    # Data](https://docs.aws.amazon.com/sagemaker/latest/dg/model-monitor-data-capture.html).
    member inference_id : ::String, "InferenceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Inference-Id"}

    # An optional JMESPath expression used to override the
    # `EnableExplanations` parameter of the `ClarifyExplainerConfig` API.
    # See the
    # [EnableExplanations](https://docs.aws.amazon.com/sagemaker/latest/dg/clarify-online-explainability-create-endpoint.html#clarify-online-explainability-create-endpoint-enable)
    # section in the developer guide for more information.
    member enable_explanations : ::String, "EnableExplanations", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Enable-Explanations"}

    # If the endpoint hosts one or more inference components, this parameter
    # specifies the name of inference component to invoke.
    member inference_component_name : ::String, "InferenceComponentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Inference-Component"}

    # Creates a stateful session or identifies an existing one. You can do
    # one of the following:
    #
    # - Create a stateful session by specifying the value `NEW_SESSION`.
    # - Send your request to an existing stateful session by specifying the
    #   ID of that session.
    #
    # With a stateful session, you can send multiple requests to a stateful
    # model. When you create a session with a stateful model, the model must
    # create the session ID and set the expiration time. The model must also
    # provide that information in the response to your request. You can get
    # the ID and timestamp from the `NewSessionId` response parameter. For
    # any subsequent request where you specify that session ID, SageMaker AI
    # routes the request to the same instance that supports the session.
    member session_id : ::String, "SessionId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Session-Id"}

    # An optional, stable identifier that serves as a routing hint for
    # prefix-aware routing. The service routes requests with the same prefix
    # and the same identifier to the same instance. If requests from
    # different applications might have the same prompt prefix, set a
    # different identifier for each application to differentiate their
    # routing decisions.
    #
    # Applies only to endpoints configured with a `RoutingStrategy` of
    # `PREFIX_AWARE`.
    member prefix_aware_id : ::String, "PrefixAwareId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Prefix-Aware-Id"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_name="
      @endpoint_name.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", custom_attributes="
      io << "[REDACTED]"
      io << ", target_model="
      @target_model.inspect(io)
      io << ", target_variant="
      @target_variant.inspect(io)
      io << ", target_container_hostname="
      @target_container_hostname.inspect(io)
      io << ", inference_id="
      @inference_id.inspect(io)
      io << ", enable_explanations="
      @enable_explanations.inspect(io)
      io << ", inference_component_name="
      @inference_component_name.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", prefix_aware_id="
      @prefix_aware_id.inspect(io)
      io << ">"
    end
  end

  class InvokeEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Includes the inference provided by the model.
    #
    # For information about the format of the response body, see [Common
    # Data
    # Formats-Inference](https://docs.aws.amazon.com/sagemaker/latest/dg/cdf-inference.html).
    #
    # If the explainer is activated, the body includes the explanations
    # provided by the model. For more information, see the **Response
    # section** under [Invoke the
    # Endpoint](https://docs.aws.amazon.com/sagemaker/latest/dg/clarify-online-explainability-invoke-endpoint.html#clarify-online-explainability-response)
    # in the Developer Guide.
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    # The MIME type of the inference returned from the model container.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # Identifies the production variant that was invoked.
    member invoked_production_variant : ::String, "InvokedProductionVariant", ignore_serialize: true, http: {location: :header, wire: "x-Amzn-Invoked-Production-Variant"}

    # Provides additional information in the response about the inference
    # returned by a model hosted at an Amazon SageMaker AI endpoint. The
    # information is an opaque value that is forwarded verbatim. You could
    # use this value, for example, to return an ID received in the
    # `CustomAttributes` header of a request or other metadata that a
    # service endpoint was programmed to produce. The value must consist of
    # no more than 1024 visible US-ASCII characters as specified in [Section
    # 3.3.6. Field Value
    # Components](https://tools.ietf.org/html/rfc7230#section-3.2.6) of the
    # Hypertext Transfer Protocol (HTTP/1.1). If the customer wants the
    # custom attribute returned, the model must set the custom attribute to
    # be included on the way back.
    #
    # The code in your model is responsible for setting or updating any
    # custom attributes in the response. If your code does not set this
    # value in the response, an empty value is returned. For example, if a
    # custom attribute represents the trace ID, your model can prepend the
    # custom attribute with `Trace ID:` in your post-processing function.
    #
    # This feature is currently supported in the Amazon Web Services SDKs
    # but not in the Amazon SageMaker AI Python SDK.
    member custom_attributes : ::String, "CustomAttributes", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Custom-Attributes"}

    # If you created a stateful session with your request, the ID and
    # expiration time that the model assigns to that session.
    member new_session_id : ::String, "NewSessionId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-New-Session-Id"}

    # If you closed a stateful session with your request, the ID of that
    # session.
    member closed_session_id : ::String, "ClosedSessionId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Closed-Session-Id"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", invoked_production_variant="
      @invoked_production_variant.inspect(io)
      io << ", custom_attributes="
      io << "[REDACTED]"
      io << ", new_session_id="
      @new_session_id.inspect(io)
      io << ", closed_session_id="
      @closed_session_id.inspect(io)
      io << ">"
    end
  end

  class InvokeEndpointWithResponseStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the endpoint that you specified when you created the
    # endpoint using the
    # [CreateEndpoint](https://docs.aws.amazon.com/sagemaker/latest/dg/API_CreateEndpoint.html)
    # API.
    member endpoint_name : ::String, "EndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointName"}

    # **Required.**
    # Provides input data, in the format specified in the `ContentType`
    # request header. Amazon SageMaker AI passes all of the data in the body
    # to the model.
    #
    # For information about the format of the request body, see [Common Data
    # Formats-Inference](https://docs.aws.amazon.com/sagemaker/latest/dg/cdf-inference.html).
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    # The MIME type of the input data in the request body.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The desired MIME type of the inference response from the model
    # container.
    member accept : ::String, "Accept", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Accept"}

    # Provides additional information about a request for an inference
    # submitted to a model hosted at an Amazon SageMaker AI endpoint. The
    # information is an opaque value that is forwarded verbatim. You could
    # use this value, for example, to provide an ID that you can use to
    # track a request or to provide other metadata that a service endpoint
    # was programmed to process. The value must consist of no more than 1024
    # visible US-ASCII characters as specified in [Section 3.3.6. Field
    # Value
    # Components](https://datatracker.ietf.org/doc/html/rfc7230#section-3.2.6)
    # of the Hypertext Transfer Protocol (HTTP/1.1).
    #
    # The code in your model is responsible for setting or updating any
    # custom attributes in the response. If your code does not set this
    # value in the response, an empty value is returned. For example, if a
    # custom attribute represents the trace ID, your model can prepend the
    # custom attribute with `Trace ID:` in your post-processing function.
    #
    # This feature is currently supported in the Amazon Web Services SDKs
    # but not in the Amazon SageMaker AI Python SDK.
    member custom_attributes : ::String, "CustomAttributes", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Custom-Attributes"}

    # Specify the production variant to send the inference request to when
    # invoking an endpoint that is running two or more variants. Note that
    # this parameter overrides the default behavior for the endpoint, which
    # is to distribute the invocation traffic based on the variant weights.
    #
    # For information about how to use variant targeting to perform a/b
    # testing, see [Test models in
    # production](https://docs.aws.amazon.com/sagemaker/latest/dg/model-ab-testing.html)
    member target_variant : ::String, "TargetVariant", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Target-Variant"}

    # If the endpoint hosts multiple containers and is configured to use
    # direct invocation, this parameter specifies the host name of the
    # container to invoke.
    member target_container_hostname : ::String, "TargetContainerHostname", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Target-Container-Hostname"}

    # An identifier that you assign to your request.
    member inference_id : ::String, "InferenceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Inference-Id"}

    # If the endpoint hosts one or more inference components, this parameter
    # specifies the name of inference component to invoke for a streaming
    # response.
    member inference_component_name : ::String, "InferenceComponentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Inference-Component"}

    # The ID of a stateful session to handle your request.
    #
    # You can't create a stateful session by using the
    # `InvokeEndpointWithResponseStream` action. Instead, you can create one
    # by using the `InvokeEndpoint` action. In your request, you specify
    # `NEW_SESSION` for the `SessionId` request parameter. The response to
    # that request provides the session ID for the `NewSessionId` response
    # parameter.
    member session_id : ::String, "SessionId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Session-Id"}

    # An optional, stable identifier that serves as a routing hint for
    # prefix-aware routing. The service routes requests with the same prefix
    # and the same identifier to the same instance. If requests from
    # different applications might have the same prompt prefix, set a
    # different identifier for each application to differentiate their
    # routing decisions.
    #
    # Applies only to endpoints configured with a `RoutingStrategy` of
    # `PREFIX_AWARE`.
    member prefix_aware_id : ::String, "PrefixAwareId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Prefix-Aware-Id"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_name="
      @endpoint_name.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", custom_attributes="
      io << "[REDACTED]"
      io << ", target_variant="
      @target_variant.inspect(io)
      io << ", target_container_hostname="
      @target_container_hostname.inspect(io)
      io << ", inference_id="
      @inference_id.inspect(io)
      io << ", inference_component_name="
      @inference_component_name.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", prefix_aware_id="
      @prefix_aware_id.inspect(io)
      io << ">"
    end
  end

  class InvokeEndpointWithResponseStreamResponse
    include ::JSON::Serializable

    # **Required.**
    @[::JSON::Field(key: "Body", ignore: true)]
    @body : ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntime::ResponseStream::Type)? = nil
    define_field_accessors(body, ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntime::ResponseStream::Type))

    # The MIME type of the inference returned from the model container.
    @[::JSON::Field(key: "ContentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # Identifies the production variant that was invoked.
    @[::JSON::Field(key: "InvokedProductionVariant", ignore_serialize: true)]
    @invoked_production_variant : ::String? = nil
    define_field_accessors(invoked_production_variant, ::String)

    # Provides additional information in the response about the inference
    # returned by a model hosted at an Amazon SageMaker AI endpoint. The
    # information is an opaque value that is forwarded verbatim. You could
    # use this value, for example, to return an ID received in the
    # `CustomAttributes` header of a request or other metadata that a
    # service endpoint was programmed to produce. The value must consist of
    # no more than 1024 visible US-ASCII characters as specified in [Section
    # 3.3.6. Field Value
    # Components](https://tools.ietf.org/html/rfc7230#section-3.2.6) of the
    # Hypertext Transfer Protocol (HTTP/1.1). If the customer wants the
    # custom attribute returned, the model must set the custom attribute to
    # be included on the way back.
    #
    # The code in your model is responsible for setting or updating any
    # custom attributes in the response. If your code does not set this
    # value in the response, an empty value is returned. For example, if a
    # custom attribute represents the trace ID, your model can prepend the
    # custom attribute with `Trace ID:` in your post-processing function.
    #
    # This feature is currently supported in the Amazon Web Services SDKs
    # but not in the Amazon SageMaker AI Python SDK.
    @[::JSON::Field(key: "CustomAttributes", ignore_serialize: true)]
    @custom_attributes : ::String? = nil
    define_field_accessors(custom_attributes, ::String)

    def initialize(
      @body : ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntime::ResponseStream::Type)? = nil,
      @content_type : ::String? = nil,
      @invoked_production_variant : ::String? = nil,
      @custom_attributes : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntime::ResponseStream::Type)) : self
      result = new
      result.body = event_stream
      result.content_type = AWS::Core::HttpField.from_header(response.headers["X-Amzn-SageMaker-Content-Type"]?, ::String)
      result.invoked_production_variant = AWS::Core::HttpField.from_header(response.headers["x-Amzn-Invoked-Production-Variant"]?, ::String)
      result.custom_attributes = AWS::Core::HttpField.from_header(response.headers["X-Amzn-SageMaker-Custom-Attributes"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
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

    member message : ::String, "Message"

    # Original status code.
    member original_status_code : ::Int32, "OriginalStatusCode"

    # Original message.
    member original_message : ::String, "OriginalMessage"

    # The Amazon Resource Name (ARN) of the log stream.
    member log_stream_arn : ::String, "LogStreamArn"

    define_shape_methods
  end

  # Model (owned by the customer in the container) returned 4xx or 5xx error
  # code.
  class ModelError < ServiceError
    json_error ModelErrorPayload, message: message, message_key: "Message"
  end

  struct ModelNotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Either a serverless endpoint variant's resources are still being
  # provisioned, or a multi-model endpoint is still downloading or loading
  # the target model. Wait and try your request again.
  class ModelNotReadyException < ServiceError
    json_error ModelNotReadyExceptionPayload, message: message, message_key: "Message"
  end

  struct ModelStreamErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # This error can have the following error codes:
    #
    # ModelInvocationTimeExceeded
    #
    # The model failed to finish sending the response within the timeout
    # period allowed by Amazon SageMaker AI.
    #
    # StreamBroken
    #
    # The Transmission Control Protocol (TCP) connection between the client
    # and the model was reset or closed.
    member error_code : ::String, "ErrorCode"

    define_shape_methods
  end

  # An error occurred while streaming the response body. This error can have
  # the following error codes:
  #
  # ModelInvocationTimeExceeded
  #
  # The model failed to finish sending the response within the timeout
  # period allowed by Amazon SageMaker AI.
  #
  # StreamBroken
  #
  # The Transmission Control Protocol (TCP) connection between the client
  # and the model was reset or closed.
  class ModelStreamError < ServiceError
    json_error ModelStreamErrorPayload, message: message, message_key: "Message"
  end

  # A wrapper for pieces of the payload that's returned in response to a
  # streaming inference request. A streaming inference response consists of
  # one or more payload parts.
  class PayloadPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A blob that contains part of the response for your streaming inference
    # request.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bytes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A stream of payload parts. Each part contains a portion of the response
  # for a streaming inference request.
  module ResponseStream
    module Readers
      define_variant_readers(
        {as_payload_part, Variants::PayloadPart, AWS::SageMakerRuntime::PayloadPart},
        {as_model_stream_error, Variants::ModelStreamError, AWS::SageMakerRuntime::ModelStreamError},
        {as_internal_stream_failure, Variants::InternalStreamFailure, AWS::SageMakerRuntime::InternalStreamFailure},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A wrapper for pieces of the payload that's returned in response to a
      # streaming inference request. A streaming inference response consists
      # of one or more payload parts.
      class PayloadPart
        getter value : AWS::SageMakerRuntime::PayloadPart

        def initialize(@value : AWS::SageMakerRuntime::PayloadPart)
        end

        include Readers
        override_variant_reader(as_payload_part, AWS::SageMakerRuntime::PayloadPart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerRuntime::PayloadPart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An error occurred while streaming the response body. This error can
      # have the following error codes:
      #
      # ModelInvocationTimeExceeded
      #
      # The model failed to finish sending the response within the timeout
      # period allowed by Amazon SageMaker AI.
      #
      # StreamBroken
      #
      # The Transmission Control Protocol (TCP) connection between the client
      # and the model was reset or closed.
      class ModelStreamError
        getter value : AWS::SageMakerRuntime::ModelStreamError

        def initialize(@value : AWS::SageMakerRuntime::ModelStreamError)
        end

        include Readers
        override_variant_reader(as_model_stream_error, AWS::SageMakerRuntime::ModelStreamError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerRuntime::ModelStreamError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The stream processing failed because of an unknown error, exception or
      # failure. Try your request again.
      class InternalStreamFailure
        getter value : AWS::SageMakerRuntime::InternalStreamFailure

        def initialize(@value : AWS::SageMakerRuntime::InternalStreamFailure)
        end

        include Readers
        override_variant_reader(as_internal_stream_failure, AWS::SageMakerRuntime::InternalStreamFailure)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerRuntime::InternalStreamFailure.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PayloadPart | Variants::ModelStreamError | Variants::InternalStreamFailure | Unknown

    define_variant_factories(
      {payload_part, PayloadPart, AWS::SageMakerRuntime::PayloadPart},
      {model_stream_error, ModelStreamError, AWS::SageMakerRuntime::ModelStreamError},
      {internal_stream_failure, InternalStreamFailure, AWS::SageMakerRuntime::InternalStreamFailure},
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
                 when "PayloadPart"           then Variants::PayloadPart.new(pull)
                 when "ModelStreamError"      then Variants::ModelStreamError.new(pull)
                 when "InternalStreamFailure" then Variants::InternalStreamFailure.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResponseStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResponseStream",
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
              in Variants::PayloadPart           then "PayloadPart"
              in Variants::ModelStreamError      then "ModelStreamError"
              in Variants::InternalStreamFailure then "InternalStreamFailure"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerRuntime::ResponseStream::Unknown"))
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
        pull.read_array { arr << ::AWS::SageMakerRuntime::ResponseStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerRuntime::ResponseStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerRuntime::ResponseStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerRuntime::ResponseStream.to_json(__v, json) } }
        end
      end
    end
  end

  struct ServiceUnavailablePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is unavailable. Try your call again.
  class ServiceUnavailable < ServiceError
    json_error ServiceUnavailablePayload, message: message, message_key: "Message"
  end

  struct ValidationErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Inspect your request and try again.
  class ValidationError < ServiceError
    json_error ValidationErrorPayload, message: message, message_key: "Message"
  end
end
