require "./protocol_tests_writer"

# Emits `spec/protocol_tests/<Service>_response_tests_spec.cr` for a
# protocol-test service. Each client-side `httpResponseTests` fixture becomes
# an `it` that parses the fixture response with the generated parser and
# asserts the test's `params` are a subset of the result's
# `to_protocol_test_form`. Unit-output fixtures are dispatched through the
# client against a stubbed transport instead.
class AWS::Codegen::Render::ResponseTests
  include AWS::Codegen::Render::ProtocolTestsWriter

  def to_s(io : IO) : Nil
    emit_tests(io, "httpResponseTests")
  end

  private def operation_tests(op)
    op.traits.try(&.http_response_tests)
  end

  private def emit_shape_tests(io : IO, shape_key : String, shape) : Nil
    case shape
    when ServiceAPI::Shape::Operation
      emit_operation_tests(io, shape_key, shape)
    when ServiceAPI::Shape::Structure
      emit_error_tests(io, shape_key, shape)
    end
  end

  private def emit_cross_service_operation_tests(io : IO, module_name : String, op_shape_id : String, op : ServiceAPI::Shape::Operation) : Nil
    return unless tests = operation_tests(op)
    return if tests.empty?
    real_output_type = "AWS::#{module_name}::#{op_shape_id.split('#').last}Response"
    each_client_test(tests) do |test|
      # The cross-service fixtures are all restXml, whose outputs have
      # `from_response`.
      emit_response(io, test)
      io << "    parsed = " << real_output_type << ".from_response(response)\n"
      # Real-service outputs lack `ProtocolTestForm`, so compare top-level
      # params by `.to_s` (the fixtures' params are scalars).
      params_h = test.params.as_h?
      if params_h.nil? || params_h.empty?
        io << "    parsed.should_not be_nil\n"
      else
        params_h.each do |key, value|
          io << "    parsed." << key.underscore << ".to_s.should eq(" << value.raw.to_s.inspect << ")\n"
        end
      end
      io << "  end\n"
    end
  end

  private def emit_operation_tests(io : IO, op_shape_id : String, op : ServiceAPI::Shape::Operation) : Nil
    return unless tests = operation_tests(op)
    return if tests.empty?

    output_target = op.output.target
    if output_target == "smithy.api#Unit"
      emit_unit_output_tests(io, op_shape_id, op.input.target, tests)
      return
    end

    output_shape = @shapes[output_target]?.as?(ServiceAPI::Shape::Structure)
    return if output_shape.nil?

    output_type = "AWS::#{@module_name}::#{@renderer.canonicalize_name(output_target)}"
    parse = output_parse_expression(output_type, output_shape, op_shape_id)
    each_client_test(tests) do |test|
      expression = client_error_correction_fixture?(test) ? "#{parse}.tap(&.correct_required_defaults!)" : parse
      emit_it_block(io, test, expression)
    end
  end

  private def output_parse_expression(type : String, shape, operation_id : String) : String
    if @protocol.aws_query? || @protocol.ec2_query?
      # ec2Query has no <OpResult> wrapper.
      node = @renderer.canonicalize_name(operation_id) + (@protocol.ec2_query? ? "Response" : "Result")
      "ProtocolTestRunner.parse_query_response(body, #{type}, #{node.inspect})"
    elsif @protocol.rest_xml? || (@protocol.rest_json1? && AWS::Codegen::Render::Operation.http_response_bound?(shape.members))
      "#{type}.from_response(response)"
    elsif @protocol.rpc_v2_cbor?
      "(body.empty? ? #{type}.new : #{type}.from_cbor(body))"
    else
      %(#{type}.from_json(body.empty? ? "{}" : body))
    end
  end

  # Fixtures checking client error correction of missing required members.
  # Their parse is followed by `correct_required_defaults!`, as the client's
  # dispatch does.
  private def client_error_correction_fixture?(test) : Bool
    id = test.id
    id.includes?("ClientErrorCorrects") && id.includes?("WhenServerFailsToSerializeRequiredValues")
  end

  # `Unit`-output fixtures have nothing to compare, so the test calls the
  # client against the stubbed fixture response and passes if it doesn't raise.
  private def emit_unit_output_tests(io : IO, op_shape_id : String, input_target : String, tests) : Nil
    op_method = @renderer.canonicalize_name(op_shape_id).underscore
    each_client_test(tests) do |test|
      emit_response_setup(io, test)
      # An empty input is enough: only the response is under test.
      call_expr =
        if input_target == "smithy.api#Unit"
          "client.#{op_method}"
        else
          input_type = "AWS::#{@module_name}::#{@renderer.canonicalize_name(input_target)}"
          "client.#{op_method}(#{input_type}.from_json(\"{}\"))"
        end
      io << "    ProtocolTestRunner.stub_response(" << test.code << ", body, headers) do\n"
      io << "      " << call_expr << "\n"
      io << "    end\n"
      io << "  end\n"
    end
  end

  private def emit_error_tests(io : IO, error_shape_id : String, struct_shape : ServiceAPI::Shape::Structure) : Nil
    traits = struct_shape.traits
    return if traits.nil?
    return if traits.error.nil?
    tests = traits.http_response_tests
    return if tests.empty?

    error_type = "AWS::#{@module_name}::#{@renderer.canonicalize_name(error_shape_id)}"
    parser = case @protocol
             when .aws_query? then "AWS::QueryClient.parse_error_envelope"
             when .ec2_query? then "AWS::QueryClient.parse_ec2_error_envelope"
             end
    # Query errors with only a message are checked against the envelope.
    if parser && struct_shape.members.keys.all? { |name| name.downcase == "message" }
      each_client_test(tests) do |test|
        emit_message_only_error_test(io, test, error_type, parser, error_code(test, error_shape_id, traits))
      end
      return
    end

    args = parser ? "body, #{parser}(body), response.status_code" : "response, body"
    each_client_test(tests) do |test|
      emit_response(io, test)
      io << "    error = " << error_type << ".from_response(" << args << ")\n"
      io << "    error.aws_error_code.should eq(" << error_code(test, error_shape_id, traits).inspect << ")\n"
      # Only the payload implements ProtocolTestForm.
      emit_params_assertion(io, test, "error.payload")
    end
  end

  # The code the client reads from an error fixture: the shape name, or its
  # `@awsQueryError` code where the protocol puts that on the wire (query
  # envelopes, and `x-amzn-query-error` of query-compatible services).
  private def error_code(test, error_shape_id : String, traits) : String
    query_code = @protocol.aws_query? || test.headers.keys.any? { |name| name.downcase == "x-amzn-query-error" }
    legacy = traits.aws_query_error.try(&.code) if query_code
    legacy || error_shape_id.split('#').last
  end

  # Asserts the error envelope parser extracts the fixture's code and message.
  private def emit_message_only_error_test(io : IO, test, error_type : String, parser : String, code : String) : Nil
    emit_test_header(io, test)
    emit_body_assignment(io, test.body || "")
    io << "    parsed = " << parser << "(body)\n"
    io << "    parsed.code.should eq(" << code.inspect << ")\n"
    expected_message = test.params.raw.as?(Hash(String, ::JSON::Any)).try(&.["Message"]?.try(&.raw.as?(String)))
    if expected_message
      io << "    parsed.message.should eq(" << expected_message.inspect << ")\n"
    else
      # No expected message: check the error builds without raising.
      io << "    _ = " << error_type << ".from_response(body, parsed, " << test.code << ")\n"
    end
    io << "  end\n"
  end

  private def emit_it_block(io : IO, test, expression : String) : Nil
    emit_response(io, test)
    io << "    actual_object = " << expression << "\n"
    emit_params_assertion(io, test, "actual_object")
  end

  # Compares the fixture's `params` with the object, and closes the example.
  private def emit_params_assertion(io : IO, test, object : String) : Nil
    io << "    actual = " << object << ".to_protocol_test_form\n"
    io << "    expected = ::JSON.parse(" << test.params.to_json.inspect << ")\n"
    io << "    ProtocolTestRunner.assert_subset(actual, expected)\n"
    io << "  end\n"
  end

  private def emit_response(io : IO, test) : Nil
    emit_response_setup(io, test)
    io << "    response = ::HTTP::Client::Response.new(" << test.code << ", body: body, headers: headers)\n"
  end

  private def emit_response_setup(io : IO, test) : Nil
    emit_test_header(io, test)
    emit_body_assignment(io, test.body || "")
    io << "    headers = ::HTTP::Headers.new\n"
    test.headers.each do |k, v|
      io << "    headers[" << k.inspect << "] = " << v.inspect << "\n"
    end
  end

  # The fixture body as the test's `body` local. RPC v2 CBOR fixture
  # bodies are base64.
  private def emit_body_assignment(io : IO, body_str : String) : Nil
    if @protocol.rpc_v2_cbor?
      io << "    body = ::String.new(::Base64.decode(" << body_str.inspect << "))\n"
    else
      io << "    body = " << body_str.inspect << "\n"
    end
  end
end
