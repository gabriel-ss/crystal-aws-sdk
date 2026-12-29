require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SageMakerRuntimeHTTP2
  struct InputValidationErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error message.
    member message : ::String, "Message"

    # Error code.
    member error_code : ::String, "ErrorCode"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class InputValidationError < ServiceError
    json_error InputValidationErrorPayload, message: message, message_key: "Message"
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error message.
    member message : ::String, "Message"

    # Error code.
    member error_code : ::String, "ErrorCode"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "Message"
  end

  struct InternalStreamFailurePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Internal stream failure that occurs during streaming.
  class InternalStreamFailure < ServiceError
    json_error InternalStreamFailurePayload, message: message, message_key: "Message"
  end

  class InvokeEndpointWithBidirectionalStreamRequest
    include ::JSON::Serializable

    # **Required.**
    # The name of the endpoint to invoke.
    @[::JSON::Field(key: "EndpointName", ignore_serialize: true)]
    @endpoint_name : ::String? = nil
    define_field_accessors(endpoint_name, ::String)

    # **Required.**
    # The request payload stream.
    @[::JSON::Field(key: "Body", ignore: true)]
    @body : ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntimeHTTP2::RequestStreamEvent::Type)? = nil
    define_field_accessors(body, ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntimeHTTP2::RequestStreamEvent::Type))

    # Target variant for the request.
    @[::JSON::Field(key: "TargetVariant", ignore_serialize: true)]
    @target_variant : ::String? = nil
    define_field_accessors(target_variant, ::String)

    # Model invocation path.
    @[::JSON::Field(key: "ModelInvocationPath", ignore_serialize: true)]
    @model_invocation_path : ::String? = nil
    define_field_accessors(model_invocation_path, ::String)

    # Model query string.
    @[::JSON::Field(key: "ModelQueryString", ignore_serialize: true)]
    @model_query_string : ::String? = nil
    define_field_accessors(model_query_string, ::String)

    def initialize(
      @endpoint_name : ::String? = nil,
      @body : ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntimeHTTP2::RequestStreamEvent::Type)? = nil,
      @target_variant : ::String? = nil,
      @model_invocation_path : ::String? = nil,
      @model_query_string : ::String? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __target_variant = @target_variant
      headers.add("X-Amzn-SageMaker-Target-Variant", AWS::Core::HttpField.to_header(__target_variant)) unless __target_variant.nil?
      __model_invocation_path = @model_invocation_path
      headers.add("X-Amzn-SageMaker-Model-Invocation-Path", AWS::Core::HttpField.to_header(__model_invocation_path)) unless __model_invocation_path.nil?
      __model_query_string = @model_query_string
      headers.add("X-Amzn-SageMaker-Model-Query-String", AWS::Core::HttpField.to_header(__model_query_string)) unless __model_query_string.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("InvokeEndpointWithBidirectionalStreamRequest", "endpoint_name") if @endpoint_name.nil?
      raise ::AWS::MissingRequiredFieldError.new("InvokeEndpointWithBidirectionalStreamRequest", "body") if @body.nil?
      @body.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::SageMakerRuntimeHTTP2::RequestStreamEvent::Variants::PayloadPart
            __u1.value.validate!
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.body = (payload_body = response.body) && !payload_body.empty? ? AWS::SageMakerRuntimeHTTP2::RequestStreamEvent.from_json(payload_body) : nil
      result.target_variant = AWS::Core::HttpField.from_header(response.headers["X-Amzn-SageMaker-Target-Variant"]?, ::String)
      result.model_invocation_path = AWS::Core::HttpField.from_header(response.headers["X-Amzn-SageMaker-Model-Invocation-Path"]?, ::String)
      result.model_query_string = AWS::Core::HttpField.from_header(response.headers["X-Amzn-SageMaker-Model-Query-String"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_name="
      @endpoint_name.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ", target_variant="
      @target_variant.inspect(io)
      io << ", model_invocation_path="
      @model_invocation_path.inspect(io)
      io << ", model_query_string="
      @model_query_string.inspect(io)
      io << ">"
    end
  end

  class InvokeEndpointWithBidirectionalStreamResponse
    include ::JSON::Serializable

    # **Required.**
    # The response payload stream.
    @[::JSON::Field(key: "Body", ignore: true)]
    @body : ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntimeHTTP2::ResponseStreamEvent::Type)? = nil
    define_field_accessors(body, ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntimeHTTP2::ResponseStreamEvent::Type))

    # The invoked production variant.
    @[::JSON::Field(key: "InvokedProductionVariant", ignore_serialize: true)]
    @invoked_production_variant : ::String? = nil
    define_field_accessors(invoked_production_variant, ::String)

    def initialize(
      @body : ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntimeHTTP2::ResponseStreamEvent::Type)? = nil,
      @invoked_production_variant : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::SageMakerRuntimeHTTP2::ResponseStreamEvent::Type)) : self
      result = new
      result.body = event_stream
      result.invoked_production_variant = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Invoked-Production-Variant"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", invoked_production_variant="
      @invoked_production_variant.inspect(io)
      io << ">"
    end
  end

  struct ModelErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error message.
    member message : ::String, "Message"

    # HTTP status code returned by model.
    member original_status_code : ::Int32, "OriginalStatusCode"

    # Original error message from the model.
    member original_message : ::String, "OriginalMessage"

    # CloudWatch log stream ARN.
    member log_stream_arn : ::String, "LogStreamArn"

    # Error code.
    member error_code : ::String, "ErrorCode"

    define_shape_methods
  end

  # An error occurred while processing the model.
  class ModelError < ServiceError
    json_error ModelErrorPayload, message: message, message_key: "Message"
  end

  struct ModelStreamErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error message.
    member message : ::String, "Message"

    # Error code.
    member error_code : ::String, "ErrorCode"

    define_shape_methods
  end

  # Model stream error that occurs during streaming.
  class ModelStreamError < ServiceError
    json_error ModelStreamErrorPayload, message: message, message_key: "Message"
  end

  # Request payload part structure.
  class RequestPayloadPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The payload bytes.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    # Data type header. Can be one of these possible values: "UTF8",
    # "BINARY".
    member data_type : ::String, "DataType"

    # Completion state header. Can be one of these possible values:
    # "PARTIAL", "COMPLETE".
    member completion_state : ::String, "CompletionState"

    # Padding string for alignment.
    member p : ::String, "P"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bytes="
      io << "[REDACTED]"
      io << ", data_type="
      @data_type.inspect(io)
      io << ", completion_state="
      @completion_state.inspect(io)
      io << ", p="
      @p.inspect(io)
      io << ">"
    end
  end

  # Request stream event union.
  module RequestStreamEvent
    module Readers
      define_variant_readers(
        {as_payload_part, Variants::PayloadPart, AWS::SageMakerRuntimeHTTP2::RequestPayloadPart},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Payload part event.
      class PayloadPart
        getter value : AWS::SageMakerRuntimeHTTP2::RequestPayloadPart

        def initialize(@value : AWS::SageMakerRuntimeHTTP2::RequestPayloadPart)
        end

        include Readers
        override_variant_reader(as_payload_part, AWS::SageMakerRuntimeHTTP2::RequestPayloadPart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerRuntimeHTTP2::RequestPayloadPart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PayloadPart | Unknown

    define_variant_factories(
      {payload_part, PayloadPart, AWS::SageMakerRuntimeHTTP2::RequestPayloadPart},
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
                 when "PayloadPart" then Variants::PayloadPart.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RequestStreamEvent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RequestStreamEvent",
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
              in Variants::PayloadPart then "PayloadPart"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerRuntimeHTTP2::RequestStreamEvent::Unknown"))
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
        pull.read_array { arr << ::AWS::SageMakerRuntimeHTTP2::RequestStreamEvent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerRuntimeHTTP2::RequestStreamEvent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerRuntimeHTTP2::RequestStreamEvent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerRuntimeHTTP2::RequestStreamEvent.to_json(__v, json) } }
        end
      end
    end
  end

  # Response payload part structure.
  class ResponsePayloadPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The payload bytes.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    # Data type header. Can be one of these possible values: "UTF8",
    # "BINARY".
    member data_type : ::String, "DataType"

    # Completion state header. Can be one of these possible values:
    # "PARTIAL", "COMPLETE".
    member completion_state : ::String, "CompletionState"

    # Padding string for alignment.
    member p : ::String, "P"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bytes="
      io << "[REDACTED]"
      io << ", data_type="
      @data_type.inspect(io)
      io << ", completion_state="
      @completion_state.inspect(io)
      io << ", p="
      @p.inspect(io)
      io << ">"
    end
  end

  # Response stream event union.
  module ResponseStreamEvent
    module Readers
      define_variant_readers(
        {as_payload_part, Variants::PayloadPart, AWS::SageMakerRuntimeHTTP2::ResponsePayloadPart},
        {as_model_stream_error, Variants::ModelStreamError, AWS::SageMakerRuntimeHTTP2::ModelStreamError},
        {as_internal_stream_failure, Variants::InternalStreamFailure, AWS::SageMakerRuntimeHTTP2::InternalStreamFailure},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Payload part event.
      class PayloadPart
        getter value : AWS::SageMakerRuntimeHTTP2::ResponsePayloadPart

        def initialize(@value : AWS::SageMakerRuntimeHTTP2::ResponsePayloadPart)
        end

        include Readers
        override_variant_reader(as_payload_part, AWS::SageMakerRuntimeHTTP2::ResponsePayloadPart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerRuntimeHTTP2::ResponsePayloadPart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Model stream error event.
      class ModelStreamError
        getter value : AWS::SageMakerRuntimeHTTP2::ModelStreamError

        def initialize(@value : AWS::SageMakerRuntimeHTTP2::ModelStreamError)
        end

        include Readers
        override_variant_reader(as_model_stream_error, AWS::SageMakerRuntimeHTTP2::ModelStreamError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerRuntimeHTTP2::ModelStreamError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Internal stream failure event.
      class InternalStreamFailure
        getter value : AWS::SageMakerRuntimeHTTP2::InternalStreamFailure

        def initialize(@value : AWS::SageMakerRuntimeHTTP2::InternalStreamFailure)
        end

        include Readers
        override_variant_reader(as_internal_stream_failure, AWS::SageMakerRuntimeHTTP2::InternalStreamFailure)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerRuntimeHTTP2::InternalStreamFailure.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PayloadPart | Variants::ModelStreamError | Variants::InternalStreamFailure | Unknown

    define_variant_factories(
      {payload_part, PayloadPart, AWS::SageMakerRuntimeHTTP2::ResponsePayloadPart},
      {model_stream_error, ModelStreamError, AWS::SageMakerRuntimeHTTP2::ModelStreamError},
      {internal_stream_failure, InternalStreamFailure, AWS::SageMakerRuntimeHTTP2::InternalStreamFailure},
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
            "ResponseStreamEvent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResponseStreamEvent",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerRuntimeHTTP2::ResponseStreamEvent::Unknown"))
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
        pull.read_array { arr << ::AWS::SageMakerRuntimeHTTP2::ResponseStreamEvent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerRuntimeHTTP2::ResponseStreamEvent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerRuntimeHTTP2::ResponseStreamEvent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerRuntimeHTTP2::ResponseStreamEvent.to_json(__v, json) } }
        end
      end
    end
  end

  struct ServiceUnavailableErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error message.
    member message : ::String, "Message"

    # Error code.
    member error_code : ::String, "ErrorCode"

    define_shape_methods
  end

  # The request has failed due to a temporary failure of the server.
  class ServiceUnavailableError < ServiceError
    json_error ServiceUnavailableErrorPayload, message: message, message_key: "Message"
  end
end
