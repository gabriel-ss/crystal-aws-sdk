# Constructor, idempotency-token filler, and the streaming / event-stream
# response constructors.
class AWS::Codegen::Render::Structure
  private def write_initialize(io : IO, members) : Nil
    io << "\n    def initialize(\n"
    members.each do |member|
      # Every param is `T? = <default-or-nil>`, required or not: required
      # members are checked by `validate!` (inputs) and `field!` (access),
      # and the response constructors build with `new` then setters.
      io << "      @" << member.property_name << " : " << member.rendered_type << "? = " << constructor_param_default(member) << ",\n"
    end
    io << "    )\n"
    io << "    end\n"
  end

  private def write_idempotency_tokens(io : IO) : Nil
    token_members = @shape_members.select(&.idempotency_token?)
    return if token_members.empty?
    io << "\n    def refresh_idempotency_tokens! : Nil\n"
    token_members.each do |member|
      io << "      @" << member.property_name << " ||= ::AWS::Core.idempotency_token_generator.call\n"
    end
    io << "    end\n"
  end

  # Keep .new and from_json defaults identical. Errors may have no body,
  # and a streaming member's modeled default is a blob, never an IO.
  private def constructor_param_default(member : AWS::Codegen::Render::ShapeMember) : String
    return "nil" if error? || member.streaming?
    return "nil" unless raw_default = member.default
    target_canonical_type = "AWS::#{@module_name}::#{@renderer.canonicalize_name(member.target_name)}" if member.target_shape.is_a?(AWS::Codegen::ServiceAPI::Shape::Enum)
    AWS::Codegen::Render.crystal_default_literal(raw_default, member.rendered_type, member.target_shape, target_canonical_type)
  end

  # Emits `self.from_event_stream_response(response, event_stream)` for
  # outputs with an event-stream member: the stream is passed in, other
  # members come from the HTTP bindings.
  private def write_from_event_stream_response(io : IO)
    event_stream_member = @shape_members.find!(&.event_stream_iterator?)
    event_stream_type = event_stream_member.rendered_type
    io << "\n    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : " << event_stream_type << ") : self\n"

    out_of_body_members = @shape_members.select { |m| out_of_body?(m) }.reject(&.event_stream_iterator?)

    io << "      result = new\n"
    # `accessor_name`, not `property_name`: a member named `hash` has the
    # setter `hash_v=`.
    io << "      result." << event_stream_member.accessor_name << " = event_stream\n"
    out_of_body_members.each do |member|
      io << "      result." << member.accessor_name << " = " << out_of_body_optional_expression(member) << "\n"
    end

    io << "      result\n"
    io << "    end\n"
  end

  # awsJson event-stream response constructor: the non-stream members come
  # from the JSON payload of the `initial-response` frame (Smithy event
  # streams), read by the op method before this is called.
  private def write_from_awsjson_event_stream_response(io : IO)
    event_stream_member = @shape_members.find!(&.event_stream_iterator?)
    event_stream_type = event_stream_member.rendered_type
    io << "\n    def self.from_awsjson_event_stream_response(response : ::HTTP::Client::Response, initial_payload : ::Bytes, event_stream : " << event_stream_type << ") : self\n"
    io << "      result = initial_payload.empty? ? new : from_json(::String.new(initial_payload))\n"
    io << "      result." << event_stream_member.accessor_name << " = event_stream\n"
    io << "      result\n"
    io << "    end\n"
  end

  # Emits `self.from_streaming_response(response)` for outputs whose
  # `@httpPayload` is `@streaming`: the payload member gets the body IO,
  # other members come from the HTTP bindings.
  private def write_from_streaming_response(io : IO)
    io << "\n    def self.from_streaming_response(response : ::HTTP::Client::Response) : self\n"

    streaming_payload_member = @shape_members.find { |m| m.http_payload? && m.streaming? }
    out_of_body_members = @shape_members.select { |m| out_of_body?(m) }.reject { |m| m.http_payload? && m.streaming? }
    streaming_accessor = streaming_payload_member.try(&.accessor_name)

    # Stubbed responses (WebMock) have `body` but no `body_io?`.
    io << "      __body_io = response.body_io? || ::IO::Memory.new(response.body || \"\")\n"

    io << "      result = new\n"
    if streaming_accessor
      io << "      result." << streaming_accessor << " = __body_io\n"
    end
    out_of_body_members.each do |member|
      io << "      result." << member.accessor_name << " = " << out_of_body_optional_expression(member) << "\n"
    end
    emit_response_checksum_algorithm_reader(io, "result", "response")

    io << "      result\n"
    io << "    end\n"
  end
end
