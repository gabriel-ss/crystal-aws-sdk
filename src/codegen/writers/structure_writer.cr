# Structure-shape emitter for inputs, outputs, nested structs and errors.
# `to_s` dispatches by protocol; the emission itself lives in the files
# under `structure_writer/`.
class AWS::Codegen::Render::Structure
  def to_s(io : IO) : Nil
    return write_error(io) if error?
    dsl = dsl_form?

    io << "require \"../core/macros/shape_dsl\"\n" if dsl
    io << "module AWS::" << @module_name << "\n"
    io << Doc.format_with_deprecation(@deprecated, @documentation, indent: "  ")
    io << "  class " << @shape_name << "\n"
    io << "    include ::AWS::Core::QueryEncodable\n" if query_protocol? && input_reachable?
    io << "    include ::JSON::Serializable\n" if json_serializable?
    if dsl
      write_dsl_structure(io)
    else
      write_expanded_structure(io)
    end
    emit_sensitive_inspect(io)
    io << "  end\n"
    io << "end\n\n"
  end

  private def query_protocol? : Bool
    @protocol.aws_query? || @protocol.ec2_query?
  end

  # Whether this structure uses the shape macros and their generic methods.
  def dsl_form? : Bool
    case @protocol
    when .rest_xml?               then false
    when .aws_query?, .ec2_query? then query_dsl_eligible?
    else                               json_dsl_eligible?
    end
  end

  private def write_error(io : IO) : Nil
    return write_error_dsl(io) if error_dsl_eligible?
    case @protocol
    when .rest_xml?               then write_rest_xml_error_wrapper(io)
    when .aws_query?, .ec2_query? then write_query_error_wrapper(io)
    else                               write_json_error_wrapper(io)
    end
  end

  private def write_dsl_structure(io : IO) : Nil
    if query_protocol?
      emit_protocol_test_form_include(io)
      io << "    include ::AWS::Core::ShapeDSL::Lazy\n"
      io << "    include ::AWS::Core::ShapeDSL::QueryEncoding\n" if input_reachable?
      io << "    include ::AWS::Core::ShapeDSL::XmlDecoding\n" if output_reachable?
    else
      io << "    include ::AWS::Core::ShapeDSL::Lazy\n"
      io << "    include ::AWS::Core::ShapeDSL::Http\n" if @protocol.rest_json1? && (input_reachable? || has_response_metadata?)
      emit_protocol_test_form_include(io)
    end
    write_dsl_members(io, @shape_members)
    write_idempotency_tokens(io)
    write_context_params(io)
  end

  private def write_expanded_structure(io : IO) : Nil
    emit_protocol_test_form_include(io)
    write_properties(io, @shape_members)
    emit_response_checksum_algorithm_field(io) unless query_protocol?
    write_initialize(io, @shape_members)
    write_idempotency_tokens(io)
    if input_reachable?
      if @protocol.rest_json1? || @protocol.rest_xml?
        io << "\n"
        write_make_headers(io)
        io << "\n"
        write_make_params(io)
      end
      write_validate!(io)
    end
    write_correct_required_defaults!(io)
    write_context_params(io)

    case @protocol
    when .aws_query?, .ec2_query?
      write_struct_from_xml(io) if output_reachable?
      write_query_encoder(io) if input_reachable?
    when .rest_xml?
      write_rest_xml_methods(io)
    when .rest_json1?
      write_rest_json_methods(io)
    when .aws_json1_0?, .aws_json1_1?
      write_from_awsjson_event_stream_response(io) if has_event_stream_payload?
    else
      raise "Unsupported Protocol"
    end
  end

  # `ProtocolTestForm` (used only by the protocol-test runner) and its
  # `TestKey` annotations are emitted only for protocol-test services: the
  # macro is costly to compile.
  private def protocol_test_service? : Bool
    @renderer.protocol_test_service?
  end

  # Whether a shape includes `JSON::Serializable`: where JSON is the
  # wire format, and on protocol-test services, whose runner seeds
  # inputs with `from_json`. Elsewhere the include would only cost
  # compile time.
  private def json_serializable? : Bool
    @protocol.aws_json1_0? || @protocol.aws_json1_1? || @protocol.rest_json1? || protocol_test_service?
  end

  private def emit_protocol_test_form_include(io : IO, indent : String = "    ") : Nil
    return unless protocol_test_service?
    io << indent << "include ::AWS::Core::ProtocolTestForm\n"
  end

  private def emit_protocol_test_form_test_key(io : IO, member, indent : String = "    ") : Nil
    return unless protocol_test_service?
    io << indent << "@[::AWS::Core::ProtocolTestForm::TestKey(name: " << member.name.inspect << ")]\n"
  end
end
