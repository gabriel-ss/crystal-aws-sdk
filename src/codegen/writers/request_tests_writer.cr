require "./protocol_tests_writer"

# Emits `spec/protocol_tests/<Service>_request_tests_spec.cr`: one `it` per
# `httpRequestTests` fixture, comparing the captured request against the
# fixture's method / uri / headers / body.
class AWS::Codegen::Render::RequestTests
  include AWS::Codegen::Render::ProtocolTestsWriter

  # Cross-service fixtures the SDK doesn't match; emitted as `pending`.
  CROSS_SERVICE_KNOWN_DRIFT = {
    "S3OperationAddressingPreferred" => "per-op addressing overrides aren't wired through Config today",
  }

  def to_s(io : IO) : Nil
    emit_tests(io, "httpRequestTests")
  end

  private def operation_tests(op)
    op.traits.try(&.http_request_tests)
  end

  private def emit_shape_tests(io : IO, shape_key : String, shape) : Nil
    # A test namespace can hold sibling services. Limit requests to the selected service.
    return unless shape.is_a?(ServiceAPI::Shape::Operation)
    return unless @renderer.operations.has_key?(@renderer.canonicalize_name(shape_key))
    emit_operation_tests(io, shape_key, shape)
  end

  # JSON protocols build cross-service inputs via `from_json`; XML ones via kwargs.
  private def json_protocol?(protocol : String) : Bool
    protocol.starts_with?("aws.protocols#awsJson") || protocol == "aws.protocols#restJson1"
  end

  # Client config kwargs from `vendorParams.scopedConfig`; nil when the
  # fixture needs config the emitter can't translate.
  private def cross_service_config_kwargs(vendor_params) : Array({String, String})?
    return [] of {String, String} if vendor_params.nil?
    scoped = vendor_params.dig?("scopedConfig")
    return [] of {String, String} if scoped.nil?
    scoped_h = scoped.as_h?
    return [] of {String, String} if scoped_h.nil? || scoped_h.empty?
    return if scoped_h.has_key?("operation")
    client = scoped_h["client"]?.try(&.as_h?)
    return [] of {String, String} if client.nil?
    kwargs = [] of {String, String}
    client.each do |key, value|
      case key
      when "region"
        kwargs << {"region", value.as_s.inspect}
      when "s3"
        s3 = value.as_h?
        next if s3.nil?
        s3.each do |s3_key, s3_val|
          case s3_key
          when "addressing_style"
            case s3_val.as_s
            when "path"    then kwargs << {"force_path_style", "true"}
            when "virtual" then next # SDK default
            else                return
            end
          when "use_dualstack_endpoint"
            kwargs << {"use_dualstack", s3_val.as_bool.to_s}
          when "use_accelerate_endpoint"
            kwargs << {"use_accelerate", s3_val.as_bool.to_s}
          else
            return
          end
        end
      else
        return
      end
    end
    kwargs
  end

  # Constructor expression for an input struct from fixture params, recursing
  # into nested structs. `type_override` names the outermost struct. Returns
  # nil when a param can't be translated.
  private def emit_cross_service_input(target_shape_id : String, params : ::JSON::Any, cross_module : String, type_override : String? = nil) : String?
    return "nil" if params.raw.nil?
    shape = @shapes[target_shape_id]?
    case shape
    when ServiceAPI::Shape::Blob
      # Real-service Blob members are usually streaming (`IO?`).
      params.as_s?.try { |s| "IO::Memory.new(#{s.inspect})" }
    when ServiceAPI::Shape::Structure
      obj = params.as_h?
      return if obj.nil?
      type_expr = type_override || "AWS::#{cross_module}::#{target_shape_id.split('#').last}"
      members = Render.flatten_mixins(shape, @shapes)
      kwargs = [] of String
      obj.each do |member_name, value|
        target = members[member_name]?
        return if target.nil?
        rendered = emit_cross_service_input(target.target, value, cross_module)
        return if rendered.nil?
        kwargs << "#{member_name.underscore}: #{rendered}"
      end
      kwargs.empty? ? "#{type_expr}.new" : "#{type_expr}.new(#{kwargs.join(", ")})"
    when ServiceAPI::Shape::List, ServiceAPI::Shape::Map
      # Not emitted as kwargs: the bundle's element type names don't necessarily
      # match the real service's. JSON protocols fall back to `from_json`.
      nil
    else
      params.raw.inspect
    end
  end

  private def emit_cross_service_operation_tests(io : IO, module_name : String, op_shape_id : String, op : ServiceAPI::Shape::Operation) : Nil
    return unless tests = operation_tests(op)
    return if tests.empty?
    op_method = op_shape_id.split('#').last.underscore
    input_target = op.input.target
    each_client_test(tests) do |test|
      # Known drift takes precedence over skips so it shows up as `pending`.
      if drift = CROSS_SERVICE_KNOWN_DRIFT[test.id]?
        io << "  pending " << test.id.inspect << ", \"known drift: " << drift << "\"\n"
        next
      end
      config_kwargs = cross_service_config_kwargs(test.vendor_params)
      if config_kwargs.nil?
        io << "  # Skipped " << test.id.inspect << " — vendorParams references config the emitter can't translate (per-op scopedConfig or unmapped knob).\n"
        next
      end
      # Real-service input structs are named `<OpName>Request`.
      real_input_type = "AWS::#{module_name}::#{op_shape_id.split('#').last}Request"
      input_expr =
        if input_target == "smithy.api#Unit"
          nil
        else
          # Kwarg construction first (works for XML protocols). JSON protocols fall
          # back to `from_json` when params use bundle-only types the kwarg emitter
          # can't translate (ML's `Record : Hash(String, VariableValue)`).
          kwarg_expr = emit_cross_service_input(input_target, test.params, module_name, real_input_type)
          if kwarg_expr
            kwarg_expr
          elsif json_protocol?(test.protocol)
            "#{real_input_type}.from_json(#{test.params.to_json.inspect})"
          else
            io << "  # Skipped " << test.id.inspect << " — params reference a shape the emitter can't translate.\n"
            next
          end
        end
      emit_test_header(io, test)
      # Per-test client: fixtures for the same op may pin different config.
      io << "    test_config = AWS::Config.new(\n"
      has_region = config_kwargs.any? { |(k, _)| k == "region" }
      io << "      region: \"us-east-1\",\n" unless has_region
      config_kwargs.each do |(key, val)|
        io << "      " << key << ": " << val << ",\n"
      end
      io << "      credentials_provider: AWS::CredentialsResolver.static(\"AKIDEXAMPLE\", \"wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY\"),\n"
      io << "    )\n"
      io << "    test_client = AWS::" << module_name << "::Client.new(test_config)\n"
      call_expr =
        if input_expr.nil?
          "test_client.#{op_method}"
        else
          io << "    input = " << input_expr << "\n"
          "test_client.#{op_method}(input)"
        end
      emit_request_assertion(io, test, call_expr)
    end
  end

  private def emit_operation_tests(io : IO, op_shape_id : String, op : ServiceAPI::Shape::Operation) : Nil
    return unless tests = operation_tests(op)
    return if tests.empty?

    op_method = @renderer.canonicalize_name(op_shape_id).underscore
    input_target = op.input.target

    output = @shapes[op.output.target]?.as?(ServiceAPI::Shape::Structure)
    payload = output.try(&.members.find(&.[1].traits.try(&.http_payload?)))
    streaming_output = payload.try { |pair| Render.streaming_target?(pair[1], @shapes) } || false

    each_client_test(tests) do |test|
      emit_it_block(io, test, op_method, input_target, streaming_output)
    end
  end

  private def emit_it_block(io : IO, test, op_method : String, input_target : String, streaming_output : Bool = false) : Nil
    emit_test_header(io, test)
    # A fixture `host:` (e.g. `example.com/custom`) is a custom endpoint whose
    # path prefix must appear on the wire, so it gets its own client.
    local_client = "client"
    if (host = test.host) && !host.empty?
      io << "    test_config = AWS::Config.new(\n"
      io << "      region: \"us-east-1\",\n"
      io << "      credentials_provider: AWS::CredentialsResolver.static(\"AKIDEXAMPLE\", \"wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY\"),\n"
      io << "      endpoint_url: " << "https://#{host}".inspect << ",\n"
      io << "    )\n"
      io << "    test_client = AWS::" << @module_name << "::Client.new(test_config)\n"
      local_client = "test_client"
    end
    if input_target == "smithy.api#Unit"
      call_expr = "#{local_client}.#{op_method}"
    else
      input_type = "AWS::#{@module_name}::#{@renderer.canonicalize_name(input_target)}"
      # Fixture params use member names and raw blob bytes; `from_json` reads
      # wire keys and base64 blobs, so translate first.
      translated = translate_params(test.params, input_target)
      io << "    input = " << input_type << ".from_json(" << translated.to_json.inspect << ")\n"
      call_expr = "#{local_client}.#{op_method}(input)"
    end
    # Streaming-output ops are block-form; the capture never invokes the block.
    call_expr += " { |_| }" if streaming_output
    emit_request_assertion(io, test, call_expr)
  end

  private def emit_request_assertion(io : IO, test, call_expr : String) : Nil
    io << "    captured = ProtocolTestRunner.capture { " << call_expr << " }\n"
    io << "    ProtocolTestRunner.assert_request(captured,\n"
    io << "      method: " << test.method.inspect << ",\n"
    io << "      uri: " << test.uri.inspect << ",\n"

    unless test.headers.empty?
      io << "      expected_headers: {"
      test.headers.each_with_index do |(k, v), i|
        io << ", " if i > 0
        io << k.inspect << " => " << v.inspect
      end
      io << "} of ::String => ::String,\n"
    end

    emit_array_kwarg(io, "forbid_headers", test.forbid_headers)
    emit_array_kwarg(io, "require_headers_list", test.require_headers)
    emit_array_kwarg(io, "query_params", test.query_params)
    emit_array_kwarg(io, "forbid_query_params", test.forbid_query_params)
    emit_array_kwarg(io, "require_query_params", test.require_query_params)

    # Emitted even when empty: Smithy `body: ""` asserts the wire body is empty.
    test.body.try do |body|
      io << "      expected_body: " << body.inspect << ",\n"
      test.body_media_type.try { |media_type| io << "      body_media_type: " << media_type.inspect << ",\n" }
    end

    # `resolvedHost`: the expected `Host` after any `@endpoint(hostPrefix:)` substitution.
    test.resolved_host.try { |host| io << "      expected_host: " << host.inspect << ",\n" }

    io << "    )\n"
    io << "  end\n"
  end

  private def emit_array_kwarg(io : IO, name : String, values : Array(String)) : Nil
    return if values.empty?
    io << "      " << name << ": ["
    values.each_with_index do |v, i|
      io << ", " if i > 0
      io << v.inspect
    end
    io << "] of ::String,\n"
  end

  # Rewrites fixture params into the form `from_json` reads: member names become
  # wire keys (`@jsonName` / `@xmlName` / `@ec2QueryName` per protocol) and blob
  # values are base64-encoded. Document members pass through untouched.
  private def translate_params(json : ::JSON::Any, shape_id : String) : ::JSON::Any
    return base64_encode_string(json) if shape_id == "smithy.api#Blob"
    shape = @shapes[shape_id]?
    case shape
    when ServiceAPI::Shape::Blob
      base64_encode_string(json)
    when ServiceAPI::Shape::Structure
      obj = json.as_h?
      return json if obj.nil?
      members = Render.flatten_mixins(shape, @shapes)
      result = {} of String => ::JSON::Any
      obj.each do |smithy_key, value|
        target = members[smithy_key]?
        if target.nil?
          result[smithy_key] = value
          next
        end
        wire_key = wire_key_for(target, smithy_key)
        result[wire_key] = translate_params(value, target.target)
      end
      ::JSON::Any.new(result)
    when ServiceAPI::Shape::List
      arr = json.as_a?
      return json if arr.nil?
      ::JSON::Any.new(arr.map { |v| translate_params(v, shape.member.target).as(::JSON::Any) })
    when ServiceAPI::Shape::Map
      obj = json.as_h?
      return json if obj.nil?
      result = {} of String => ::JSON::Any
      obj.each { |k, v| result[k] = translate_params(v, shape.value.target) }
      ::JSON::Any.new(result)
    when ServiceAPI::Shape::ShapeUnion
      # Single-key `{tag: value}` object; the tag is renamed like a member key.
      obj = json.as_h?
      return json if obj.nil?
      result = {} of String => ::JSON::Any
      obj.each do |smithy_tag, value|
        target = shape.members[smithy_tag]?
        if target.nil?
          result[smithy_tag] = value
          next
        end
        wire_tag = wire_key_for(target, smithy_tag)
        result[wire_tag] = translate_params(value, target.target)
      end
      ::JSON::Any.new(result)
    else
      json
    end
  end

  private def base64_encode_string(json : ::JSON::Any) : ::JSON::Any
    if str = json.as_s?
      ::JSON::Any.new(Base64.strict_encode(str))
    else
      json
    end
  end

  private def wire_key_for(target : ServiceAPI::Target, fallback : String) : String
    traits = target.traits
    case @protocol
    when .rest_json1?
      traits.try(&.json_name) || fallback
    when .aws_query?, .rest_xml?
      # Fixture params use member names; `from_json` needs the `@xmlName` wire keys.
      traits.try(&.xml_name) || fallback
    when .ec2_query?
      # `@ec2QueryName` verbatim; otherwise `@xmlName` or the member name, capitalized.
      base = traits.try(&.ec2_query_name)
      if base
        base
      else
        candidate = traits.try(&.xml_name) || fallback
        candidate.empty? ? candidate : candidate[0].upcase.to_s + candidate[1..]
      end
    else
      fallback
    end
  end
end
