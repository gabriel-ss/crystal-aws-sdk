require "../errors"
require "../codecs/error_code_extractor"
require "../codecs/error_payload"
require "../codecs/json_error_message"
require "../codecs/cbor_errors"

module AWS
  # Declarative form of a generated modeled-error class: one call in
  # the class body, per protocol family, writes the `payload` getter,
  # the constructor and the `from_response` the client's error
  # dispatch calls. The payload is a macro-form structure (see
  # `AWS::Core::ShapeDSL`); `message` names its accessor carrying the
  # modeled message, if any, which wins over the envelope's.
  class ServiceError
    # awsJson / restJson1. The body is the payload object; when the
    # modeled message member is absent from it, the message comes from
    # the generic keys (`message`, `Message`, `errorMessage`) under
    # `message_key` first. `http` applies the payload's header-bound
    # members.
    macro json_error(payload, message = nil, message_key = nil, http = false)
      getter payload : {{ payload }}

      def self.from_json(pull : ::JSON::PullParser) : self
        new({{ payload }}.new(pull))
      end

      # Union members decode through `Type.new(pull)`, and modeled
      # errors appear as union members (event-stream exceptions).
      def self.new(pull : ::JSON::PullParser) : self
        from_json(pull)
      end

      def self.from_response(response : ::HTTP::Client::Response, body : String) : self
        payload = ::AWS::Core::ErrorPayload.json({{ payload }}, body)
        {% if message %}
          if payload.{{ message.id }}.nil? && !body.empty?
            payload.{{ message.id }} = ::AWS::Core::JsonErrorMessage.extract(body, modeled_key: {{ message_key }})
          end
        {% end %}
        {% if http %}
          payload.apply_http_response(response)
        {% end %}
        new(payload,
          aws_error_code: ::AWS::Core::ErrorCodeExtractor.from_response(response, body),
          aws_request_id: response.headers["x-amzn-requestid"]? || response.headers["x-amz-request-id"]?,
          http_status_code: response.status_code,
          raw_body: body,
        )
      end

      define_error_initialize({{ payload }}, {{ message }})
    end

    # A Smithy RPC v2 CBOR error: its payload is the decoded body, its
    # code the body's `__type` (or, query-compatible, the
    # `x-amzn-query-error` code).
    macro cbor_error(payload, message = nil)
      getter payload : {{ payload }}

      def self.from_response(response : ::HTTP::Client::Response, body : String) : self
        new(::AWS::Core::CBOR.error_payload({{ payload }}, body),
          aws_error_code: ::AWS::Core::CBOR.error_code(response, body),
          aws_request_id: response.headers["x-amzn-requestid"]? || response.headers["x-amz-request-id"]?,
          http_status_code: response.status_code,
          raw_body: body,
        )
      end

      define_error_initialize({{ payload }}, {{ message }})
    end

    # awsQuery / ec2Query. The client has already parsed the envelope
    # (`env`); the body is re-read only for a payload's extra modeled
    # members. An error whose only member is its message has no
    # payload type.
    macro query_error(payload = nil, ec2 = false)
      {% if payload %}
        getter payload : {{ payload }}
      {% end %}

      def self.from_response(body : ::String, env : ::AWS::QueryClient::ErrorEnvelope, status_code : ::Int32) : self
        {% if payload %}
          new(::AWS::Core::ErrorPayload.query({{ payload }}, body, ec2: {{ ec2 }}),
            message: env.message,
        {% else %}
          new(env.message,
        {% end %}
          aws_error_code: env.code,
          aws_error_type: env.type,
          aws_request_id: env.request_id,
          http_status_code: status_code,
          raw_body: body,
        )
      end

      {% if payload %}
        define_error_initialize({{ payload }})
      {% end %}
    end

    # The full base-class keyword set on every modeled error, so error
    # construction reads the same in every service; `payload` defaults
    # to the empty payload, so `Name.new(message: "boom")` works.
    macro define_error_initialize(payload, message = nil)
      def initialize(@payload : {{ payload }} = {{ payload }}.new,
                     *,
                     message : ::String? = nil,
                     aws_error_code : ::String? = nil,
                     aws_error_type : ::String? = nil,
                     aws_request_id : ::String? = nil,
                     aws_extended_request_id : ::String? = nil,
                     http_status_code : ::Int32? = nil,
                     raw_body : ::String? = nil)
        super({% if message %}@payload.{{ message.id }} || {% end %}message,
          aws_error_code: aws_error_code,
          aws_error_type: aws_error_type,
          aws_request_id: aws_request_id,
          aws_extended_request_id: aws_extended_request_id,
          http_status_code: http_status_code,
          raw_body: raw_body,
        )
      end
    end
  end
end
