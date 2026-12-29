require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SageMakerGatewayRuntime
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error. It starts with a prefix such as `Global
    # Inference Gateway: ` or `inference gateway: ` that says where the
    # error came from.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The caller is not authorized to invoke this gateway. Invoking requires
  # the `sagemaker:InvokeGlobalInferenceGateway` permission, or
  # `sagemaker:InvokeGlobalInferenceGatewayWithResponseStream` for the
  # streaming operation, on the gateway ARN. A message starting `inference
  # gateway` means the inference gateway serving the model refused the
  # request with a 401 or 403, for example for its customer identity token.
  # Its status code is in the message (the response status is 403), and up
  # to 256 bytes of its error message are quoted.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct BadGatewayExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error. It starts with a prefix such as `Global
    # Inference Gateway: ` or `inference gateway: ` that says where the
    # error came from.
    member message : ::String, "Message"

    define_shape_methods
  end

  # 502 -- The gateway could not get a usable response from the inference
  # gateway. The `Message` prefix says why:
  #
  # * `Global Inference Gateway: could not reach the inference gateway: ` --
  # the request could not be sent, or the connection closed before a
  # response arrived (for example, the connection failed, or the inference
  # gateway closed it after reading the request). * `Global Inference
  # Gateway: timed out waiting for the inference gateway` -- on the buffered
  # operation, the inference gateway stopped sending partway through the
  # response body and the gateway's read timeout expired. (The same text on
  # a GatewayTimeoutException means no response arrived.) * Any other
  # `Global Inference Gateway: ` message -- the gateway ended a response
  # before it was complete, for example because it exceeded the 10 MiB limit
  # of the buffered operation, the request exceeded its maximum duration, or
  # the inference gateway was taken out of service. * `inference gateway: `
  # -- the inference gateway serving the model returned a 502, 500, 503 or
  # another 5xx error. Its status code is in the message (the response
  # status is 502), and up to 256 bytes of its error message are quoted. *
  # `inference gateway: response ended unexpectedly` -- the inference
  # gateway's connection failed while it was sending the response.
  #
  # The inference gateway names a component in the prefix when it reports
  # one: `inference gateway (): `, where the component is `config` (the
  # inference gateway's configuration and proxy layer), `scheduler` (its
  # request scheduler), `model selector` (its model selector) or `model
  # server` (the model server).
  #
  # Not modeled as retryable: a 502 can mean the inference already ran, and
  # the gateway may already have tried another inference gateway. Standard
  # SDK retry modes may still retry a 5xx status, which would run (and bill)
  # the inference again; set max attempts to 1 if a repeated inference is
  # unacceptable.
  class BadGatewayException < ServiceError
    json_error BadGatewayExceptionPayload, message: message, message_key: "Message"
  end

  struct GatewayTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error. It starts with a prefix such as `Global
    # Inference Gateway: ` or `inference gateway: ` that says where the
    # error came from.
    member message : ::String, "Message"

    define_shape_methods
  end

  # 504 -- The inference gateway did not respond in time. The `Message`
  # prefix says whose time limit expired:
  #
  # * `Global Inference Gateway: timed out waiting for the inference
  # gateway` -- the gateway's limit on the wait for the first part of the
  # response. * `inference gateway: ` -- the inference gateway serving the
  # model returned a 504, or a 408 because it timed out waiting for the
  # request to arrive. Its status code is in the message (the response
  # status is 504), and up to 256 bytes of its error message are quoted.
  #
  # The inference gateway names a component in the prefix when it reports
  # one: `inference gateway (): `, where the component is `config` (the
  # inference gateway's configuration and proxy layer), `scheduler` (its
  # request scheduler), `model selector` (its model selector) or `model
  # server` (the model server).
  #
  # Not modeled as retryable: a timeout does not prove the inference did not
  # run, and the gateway may already have tried another inference gateway.
  # Standard SDK retry modes may still retry a 5xx status, which could run
  # (and bill) the inference again; set max attempts to 1 if a repeated
  # inference is unacceptable.
  class GatewayTimeoutException < ServiceError
    json_error GatewayTimeoutExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error. It starts with `Global Inference Gateway:
    # `, because the Global Inference Gateway returns this error itself.
    member message : ::String, "Message"

    define_shape_methods
  end

  # An unexpected internal failure occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalStreamFailurePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the failure. It starts with `Global Inference
    # Gateway: ` or `inference gateway: `, which says where the failure came
    # from.
    member message : ::String, "Message"

    define_shape_methods
  end

  # A failure after the stream started. The `Message` says where it came
  # from: `Global Inference Gateway: ` when a gateway time limit expired or
  # the inference gateway was taken out of service, or `inference gateway:
  # response ended unexpectedly` when the inference gateway's connection
  # failed while it was sending the response. The stream ends after this
  # event.
  class InternalStreamFailure < ServiceError
    json_error InternalStreamFailurePayload, message: message, message_key: "Message"
  end

  # The request for InvokeGlobalInferenceGateway.
  class InvokeGlobalInferenceGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Global Inference Gateway to invoke. IAM policies refer
    # to the gateway by its ARN,
    # `arn::sagemaker:::global-inference-gateway/`.
    member gateway_id : ::String, "GatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "GatewayId"}

    # The MIME type you want for the response. It is passed to the model
    # server.
    member accept : ::String, "Accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    # **Required.**
    # The MIME type of the request body. Pass `application/json` (parameters
    # such as `charset=utf-8` are allowed): the body is one OpenAI JSON
    # object. The Global Inference Gateway rejects other content types with
    # a 415 error.
    member content_type : ::String, "ContentType", ignore_serialize: true, required: true, http: {location: :header, wire: "Content-Type"}

    # Per-caller customer identity token (a JWT), forwarded unchanged to the
    # inference gateway, which validates it. The gateway does not use it to
    # authorize the request. Include it in the SigV4 signed headers so it
    # cannot be altered in transit. Redacted from logs, metrics and traces.
    member customer_identity_token : ::String, "CustomerIdentityToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Customer-Identity-Token"}

    # **Required.**
    # The inference request body: one OpenAI JSON object, at most 10 MiB.
    # Its content is passed to the model server unchanged, except that the
    # request is always sent with `"stream": false`: this operation returns
    # one JSON document, so a `"stream": true` in the body is overridden
    # (use InvokeGlobalInferenceGatewayWithResponseStream to stream). A body
    # that is not one JSON object, or that repeats the top-level `model` key
    # with different values, is rejected with a 400 validation error. A body
    # larger than 10 MiB is rejected with PayloadTooLargeException (413).
    # The gateway reads only `model` and `stream`, and does not store the
    # body.
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gateway_id="
      @gateway_id.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", customer_identity_token="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response from InvokeGlobalInferenceGateway.
  class InvokeGlobalInferenceGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The model server's OpenAI completion JSON, returned unchanged. A
    # response larger than 10 MiB fails with BadGatewayException (502).
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request for InvokeGlobalInferenceGatewayWithResponseStream. It has
  # the same members as the InvokeGlobalInferenceGateway request.
  class InvokeGlobalInferenceGatewayWithResponseStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Global Inference Gateway to invoke, as for
    # InvokeGlobalInferenceGateway.
    member gateway_id : ::String, "GatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "GatewayId"}

    # The MIME type you want for the response. It is passed to the model
    # server.
    member accept : ::String, "Accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    # **Required.**
    # The MIME type of the request body, as for
    # InvokeGlobalInferenceGateway. Pass `application/json`.
    member content_type : ::String, "ContentType", ignore_serialize: true, required: true, http: {location: :header, wire: "Content-Type"}

    # The customer identity token (a JWT), as for
    # InvokeGlobalInferenceGateway. It is passed unchanged to the inference
    # gateway, which validates it.
    member customer_identity_token : ::String, "CustomerIdentityToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Customer-Identity-Token"}

    # **Required.**
    # The inference request body, as for InvokeGlobalInferenceGateway,
    # except that the request is always sent with `"stream": true`: this
    # operation returns an event stream, so a `"stream": false` in the body
    # (or no `stream` key) is overridden. A body larger than 10 MiB is
    # rejected with PayloadTooLargeException (413).
    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gateway_id="
      @gateway_id.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", customer_identity_token="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response from InvokeGlobalInferenceGatewayWithResponseStream.
  class InvokeGlobalInferenceGatewayWithResponseStreamResponse
    include ::JSON::Serializable

    # The response as an AWS event stream
    # (application/vnd.amazon.eventstream).
    @[::JSON::Field(key: "Body", ignore: true)]
    @body : ::AWS::Core::EventStream::EventStream(AWS::SageMakerGatewayRuntime::ResponseStream::Type)? = nil
    define_field_accessors(body, ::AWS::Core::EventStream::EventStream(AWS::SageMakerGatewayRuntime::ResponseStream::Type))

    def initialize(
      @body : ::AWS::Core::EventStream::EventStream(AWS::SageMakerGatewayRuntime::ResponseStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::SageMakerGatewayRuntime::ResponseStream::Type)) : self
      result = new
      result.body = event_stream
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ModelStreamErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "Message"

    # The error code: `StreamBroken` if the model server's stream broke
    # before it completed, or `ModelInvocationTimeExceeded` if the model
    # exceeded its allowed invocation time.
    member error_code : (AWS::SageMakerGatewayRuntime::StreamErrorCode | ::String), "ErrorCode", converter: AWS::SageMakerGatewayRuntime::Converters::StreamErrorCode

    define_shape_methods
  end

  # Reserved for a model error during the stream. Not currently sent; a
  # failure after the stream starts is reported as InternalStreamFailure.
  class ModelStreamError < ServiceError
    json_error ModelStreamErrorPayload, message: message, message_key: "Message"
  end

  # A part of the streamed response.
  class PayloadPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bytes of this part: a chunk of the model server's server-sent
    # event (SSE) stream.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bytes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct PayloadTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error. It starts with `Global Inference Gateway:
    # `, because the Global Inference Gateway returns this error itself.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request body exceeds the 10 MiB limit. Reduce the size of the
  # payload and send the request again.
  class PayloadTooLargeException < ServiceError
    json_error PayloadTooLargeExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error. It starts with a prefix such as `Global
    # Inference Gateway: ` or `inference gateway: ` that says where the
    # error came from.
    member message : ::String, "Message"

    # The ID of the resource that was not found: the gateway ID, or the
    # model name.
    member resource_id : ::String, "ResourceId"

    # The kind of resource that was not found: the gateway, or the model.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # No gateway with this ID exists in this account and Region, or no target
  # of the gateway serves the model named in the request body. A model that
  # is served but has no available target right now returns
  # ServiceUnavailableException instead. A message starting `inference
  # gateway` means the inference gateway serving the model returned a 404;
  # up to 256 bytes of its error message are quoted.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The events in the response stream. The response arrives as PayloadPart
  # events. A failure after the stream starts arrives as one
  # InternalStreamFailure event, and then the stream ends.
  module ResponseStream
    module Readers
      define_variant_readers(
        {as_payload_part, Variants::PayloadPart, AWS::SageMakerGatewayRuntime::PayloadPart},
        {as_model_stream_error, Variants::ModelStreamError, AWS::SageMakerGatewayRuntime::ModelStreamError},
        {as_internal_stream_failure, Variants::InternalStreamFailure, AWS::SageMakerGatewayRuntime::InternalStreamFailure},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A part of the model server's response.
      class PayloadPart
        getter value : AWS::SageMakerGatewayRuntime::PayloadPart

        def initialize(@value : AWS::SageMakerGatewayRuntime::PayloadPart)
        end

        include Readers
        override_variant_reader(as_payload_part, AWS::SageMakerGatewayRuntime::PayloadPart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGatewayRuntime::PayloadPart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Reserved for a model error during the stream. Not currently sent.
      class ModelStreamError
        getter value : AWS::SageMakerGatewayRuntime::ModelStreamError

        def initialize(@value : AWS::SageMakerGatewayRuntime::ModelStreamError)
        end

        include Readers
        override_variant_reader(as_model_stream_error, AWS::SageMakerGatewayRuntime::ModelStreamError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGatewayRuntime::ModelStreamError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A failure after the stream started. The stream ends after this event.
      class InternalStreamFailure
        getter value : AWS::SageMakerGatewayRuntime::InternalStreamFailure

        def initialize(@value : AWS::SageMakerGatewayRuntime::InternalStreamFailure)
        end

        include Readers
        override_variant_reader(as_internal_stream_failure, AWS::SageMakerGatewayRuntime::InternalStreamFailure)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGatewayRuntime::InternalStreamFailure.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PayloadPart | Variants::ModelStreamError | Variants::InternalStreamFailure | Unknown

    define_variant_factories(
      {payload_part, PayloadPart, AWS::SageMakerGatewayRuntime::PayloadPart},
      {model_stream_error, ModelStreamError, AWS::SageMakerGatewayRuntime::ModelStreamError},
      {internal_stream_failure, InternalStreamFailure, AWS::SageMakerGatewayRuntime::InternalStreamFailure},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerGatewayRuntime::ResponseStream::Unknown"))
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
        pull.read_array { arr << ::AWS::SageMakerGatewayRuntime::ResponseStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerGatewayRuntime::ResponseStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerGatewayRuntime::ResponseStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerGatewayRuntime::ResponseStream.to_json(__v, json) } }
        end
      end
    end
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error. It starts with `Global Inference Gateway:
    # `, because the Global Inference Gateway returns this error itself.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is temporarily unable to serve the request, for example
  # because no capacity is available for the requested model. The request
  # was not dispatched for inference. A 503 returned by the inference
  # gateway serving the model after dispatch is reported as
  # BadGatewayException, with the 503 in its `Message`, not as this error.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  # The error codes a ModelStreamError can carry.
  ::AWS::Core.define_aws_enum(::AWS::SageMakerGatewayRuntime::StreamErrorCode, StreamErrorCode,
    {StreamBroken, "StreamBroken", "The model server's stream broke before it completed."},
    {ModelInvocationTimeExceeded, "ModelInvocationTimeExceeded", "The model exceeded its allowed invocation time mid-stream."},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error. It starts with a prefix such as `Global
    # Inference Gateway: ` or `inference gateway: ` that says where the
    # error came from.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was throttled before it was dispatched for inference. Retry
  # the request with backoff, after the `Retry-After` seconds when the
  # response carries one. A message starting `inference gateway` means the
  # last inference gateway tried for the model returned a 429. The gateway
  # may have tried others first, and they may have failed for other reasons.
  # Up to 256 bytes of its error message are quoted.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end
end
