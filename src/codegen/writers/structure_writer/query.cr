# Query-protocol (awsQuery / ec2Query) struct emission: request-side
# `encode_query_into` and the `<ErrorResponse>` error wrapper. XML response
# parsing (`write_struct_from_xml`) is shared with restXml.
class AWS::Codegen::Render::Structure
  private def query_dsl_eligible? : Bool
    return false if error? || has_event_stream_payload?
    @shape_members.none? { |m| m.xml_attribute? || m.event_stream_iterator? || (output_reachable? && xml_read_kwargs(m).nil?) }
  end

  # `member` keywords for how an awsQuery / ec2Query output member is
  # read from XML: the reader the generated code would call, encoded so
  # the shape runtime re-emits the same expression; nil when only a
  # whole expanded structure reproduces it.
  private def xml_read_kwargs(member : AWS::Codegen::Render::ShapeMember) : String?
    name = %(name: #{member.xml_response_name.inspect})
    target = member.target_shape
    if member.flattened?
      return unless target.is_a?(ServiceAPI::Shape::List)
      kind = xml_read_kind(target.member)
      return kind && "xml_read: {#{name}, flattened: true, elem: #{kind}}"
    end
    if kind = xml_read_kind(member.shape_ref)
      return "xml_read: {#{name}, kind: #{kind}}"
    end
    if target.is_a?(ServiceAPI::Shape::List) && !target.sparse? && (elem_kind = xml_read_kind(target.member))
      return "xml_read: {#{name}, kind: :list, elem: #{elem_kind}}"
    end
    expr = member.from_xml_expression
    # Inside the shape, `include ::AWS::Core::ShapeDSL` makes the DSL's modules
    # win constant lookup, so an expression naming a service shape of the same
    # name would resolve wrongly. Such members keep the expanded form.
    return if expr.matches?(SHAPE_DSL_CONSTANT_REFERENCE)
    "xml_read: {#{name}, kind: :expr, expr: #{expr}}"
  end

  # The modules `AWS::Core::ShapeDSL` defines, as an unqualified constant reference.
  SHAPE_DSL_CONSTANT_REFERENCE = /(?<![:\w])(?:Http|Lazy|XmlDecoding|QueryEncoding)\b/

  # How the shape runtime reads one XML value of `target`: an
  # `AWS::Core::XML` reader (`:read_text`, ...), `:enum` or `:struct`;
  # nil when the member keeps its generated reader expression.
  private def xml_read_kind(target : ServiceAPI::Target) : String?
    if reader = @renderer.xml_scalar_reader(target.target, target.traits.try(&.timestamp_format))
      return ":#{reader}"
    end
    case @shapes[target.target]?
    when ServiceAPI::Shape::Enum      then ":enum"
    when ServiceAPI::Shape::Structure then ":struct"
    end
  end

  private def query_encode_kwargs(member : AWS::Codegen::Render::ShapeMember) : String
    args = [%(key: #{member.query_name.inspect})]
    flattened = member.flattened? || @protocol.ec2_query?
    if member.list?
      args << "kind: :list"
      member.list_member_xml_name.try { |n| args << "member_name: #{n.inspect}" }
      args << "flattened: true" if flattened
      member.list_member_timestamp_format.try { |f| args << "format: #{f.inspect}" }
    elsif member.map?
      args << "kind: :map"
      member.map_key_xml_name.try { |n| args << "key_name: #{n.inspect}" }
      member.map_value_xml_name.try { |n| args << "value_name: #{n.inspect}" }
      args << "flattened: true" if flattened
      member.map_value_timestamp_format.try { |f| args << "value_format: #{f.inspect}" }
    elsif member.target_shape.is_a?(ServiceAPI::Shape::Structure) || member.target_shape.is_a?(ServiceAPI::Shape::ShapeUnion)
      args << "kind: :nested"
    else
      args << "kind: :scalar"
      member.timestamp_format.try { |f| args << "format: #{f.inspect}" }
    end
    "query: {#{args.join(", ")}}"
  end

  # awsQuery error: per
  # https://smithy.io/2.0/aws/protocols/aws-query-protocol.html#operation-error-serialization
  # the body is `<ErrorResponse><Error><Type/><Code/><Message/>…</Error><RequestId/></ErrorResponse>`.
  # QueryClient parses the envelope into `env`; modeled members beyond the
  # message are parsed from the body into a typed `payload` (e.g. SES's `<Name>`).
  private def write_query_error_wrapper(io : IO)
    extras = error_payload_members
    has_extras = !extras.empty?
    payload_name = "#{@shape_name}Payload"

    io << "module AWS::" << @module_name << "\n"

    write_error_payload(io, payload_name, extras) if has_extras
    emit_exception_wrapper_open(io, payload_name, has_payload: has_extras)

    io << "    def self.from_response(body : ::String, env : AWS::QueryClient::ErrorEnvelope, status_code : ::Int32) : self\n"
    if has_extras
      io << "      payload = " << payload_name << ".new\n"
      io << "      begin\n"
      io << "        reader = ::XML::Reader.new(body)\n"
      # https://smithy.io/2.0/aws/protocols/aws-ec2-query-protocol.html#operation-error-serialization
      # ec2Query wraps errors in `<Response><Errors><Error>`, awsQuery in
      # `<ErrorResponse><Error>`. Only the first `<Error>` is read, matching the
      # envelope parser, so payload and envelope describe the same error.
      io << "        __payload_parsed = false\n"
      if @protocol.ec2_query?
        io << "        AWS::Core::XML.at_root(reader, \"Response\") do\n"
        io << "          AWS::Core::XML.each_child_element(reader) do |__rname|\n"
        io << "            case __rname\n"
        io << "            when \"Errors\"\n"
        io << "              AWS::Core::XML.each_child_element(reader) do |__ename|\n"
        io << "                if __ename == \"Error\" && !__payload_parsed\n"
        io << "                  payload = " << payload_name << ".from_xml(reader)\n"
        io << "                  __payload_parsed = true\n"
        io << "                else\n"
        io << "                  AWS::Core::XML.skip_element(reader)\n"
        io << "                end\n"
        io << "              end\n"
        io << "            else AWS::Core::XML.skip_element(reader)\n"
        io << "            end\n"
        io << "          end\n"
        io << "        end\n"
      else
        io << "        AWS::Core::XML.at_root(reader, \"ErrorResponse\") do\n"
        io << "          AWS::Core::XML.each_child_element(reader) do |__name|\n"
        io << "            if __name == \"Error\" && !__payload_parsed\n"
        io << "              payload = " << payload_name << ".from_xml(reader)\n"
        io << "              __payload_parsed = true\n"
        io << "            else\n"
        io << "              AWS::Core::XML.skip_element(reader)\n"
        io << "            end\n"
        io << "          end\n"
        io << "        end\n"
      end
      io << "      rescue ::XML::Error\n"
      io << "      end\n"
      io << "      new(payload,\n"
      io << "        message: env.message,\n"
    else
      io << "      new(env.message,\n"
    end
    io << "        aws_error_code: env.code,\n"
    io << "        aws_error_type: env.type,\n"
    io << "        aws_request_id: env.request_id,\n"
    io << "        http_status_code: status_code,\n"
    io << "        raw_body: body,\n"
    io << "      )\n"
    io << "    end\n"

    if has_extras
      io << "\n"
      # No message member: `extras` excludes it; the envelope supplies `message:`.
      emit_exception_wrapper_initialize(io, payload_name, nil)
    end

    io << "  end\n"
    io << "end\n\n"
  end

  # Per https://smithy.io/2.0/aws/protocols/aws-query-protocol.html, lists
  # serialize as `<key>.member.<N>` and maps as `<key>.entry.<N>.{key,value}`
  # (1-based). Struct and union members call their own `encode_query_into`.
  private def write_query_encoder(io : IO)
    io << "\n    def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil\n"
    @shape_members.each do |member|
      io << "      __" << member.property_name << " = " << field_accessor_for(member) << "\n"
      io << "      " << query_encode_call(member)
      # Nil members are skipped; `validate!` has already checked required ones.
      io << " unless __" << member.property_name << ".nil?"
      io << "\n"
    end
    io << "    end\n"
  end

  # Reader name for a member, with the `_v` suffix on pseudo-method collisions
  # (`hash` → `hash_v`).
  private def field_accessor_for(member : AWS::Codegen::Render::ShapeMember) : String
    base = member.property_name
    base += "_v" if pseudo_method_collision?(base)
    base
  end

  private def query_encode_call(member : AWS::Codegen::Render::ShapeMember) : String
    value_expr = "__#{member.property_name}"
    key_path_expr = "[*key_path, #{member.query_name.inspect}]"
    # https://smithy.io/2.0/aws/protocols/aws-ec2-query-protocol.html#request-serialization
    # ec2Query lists and maps are always flattened.
    list_flatten = member.flattened? || @protocol.ec2_query?
    flattened_kw = list_flatten ? ", flattened: true" : ""
    if member.list?
      member_kw = member.list_member_xml_name.try { |name| ", member_name: #{name.inspect}" } || ""
      # Element timestamp format; the encoder's default is RFC 3339.
      list_fmt_kw = member.list_member_timestamp_format.try { |fmt| ", format: #{fmt.inspect}" } || ""
      "::AWS::Core::QueryEncoder.encode_list(#{value_expr}, params, #{key_path_expr}#{member_kw}#{flattened_kw}#{list_fmt_kw})"
    elsif member.map?
      key_kw = member.map_key_xml_name.try { |name| ", key_name: #{name.inspect}" } || ""
      value_kw = member.map_value_xml_name.try { |name| ", value_name: #{name.inspect}" } || ""
      # Map value timestamp format; query map keys are always strings.
      map_fmt_kw = member.map_value_timestamp_format.try { |fmt| ", value_format: #{fmt.inspect}" } || ""
      "::AWS::Core::QueryEncoder.encode_map(#{value_expr}, params, #{key_path_expr}#{key_kw}#{value_kw}#{flattened_kw}#{map_fmt_kw})"
    elsif member.target_shape.is_a?(ServiceAPI::Shape::Structure) || member.target_shape.is_a?(ServiceAPI::Shape::ShapeUnion)
      "#{value_expr}.encode_query_into(params, #{key_path_expr})"
    else
      # Scalars, enums, times, bytes. Fully qualified: bare `QueryEncoder` doesn't
      # resolve inside the service's class body. Time members pass their
      # `@timestampFormat`; the encoder's default is RFC 3339.
      fmt_kw = member.timestamp_format.try { |fmt| ", format: #{fmt.inspect}" } || ""
      "::AWS::Core::QueryEncoder.encode(#{value_expr}, params, #{key_path_expr}#{fmt_kw})"
    end
  end
end
