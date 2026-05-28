# Response-side reconstruction: `from_response(response)` and the header /
# payload extractors it uses.
class AWS::Codegen::Render::Structure
  # Builds an output structure from the HTTP response:
  #
  #   * `httpResponseCode` ← `response.status_code`
  #   * `httpHeader`       ← `response.headers[name]?`, parsed to the member type
  #   * `httpPayload`      ← `response.body` (bytes, string, or parsed structure)
  #   * everything else    ← the body (JSON, or XML on restXml)
  #
  # Every out-of-body member is assigned through its setter after construction.
  private def write_from_response(io : IO)
    io << "\n    def self.from_response(response : ::HTTP::Client::Response) : self\n"

    out_of_body_members = @shape_members.select { |member| out_of_body?(member) }
    body_members = @shape_members.reject { |member| out_of_body?(member) }
    parse_body = !has_http_payload? && !body_members.empty?

    if parse_body
      if @protocol.rest_xml?
        # Advance to the root element; an empty body yields an all-nil struct.
        io << "      body = response.body || \"\"\n"
        io << "      reader = ::XML::Reader.new(body)\n"
        io << "      loop do\n"
        io << "        break unless reader.read\n"
        io << "        break if reader.node_type.element?\n"
        io << "      end\n"
        io << "      result = from_xml(reader)\n"
      else
        # Ivars are all nilable, so an empty body parses as `{}`.
        io << "      body = response.body\n"
        io << "      result = from_json(body.nil? || body.empty? ? \"{}\" : body)\n"
      end
    else
      io << "      result = new\n"
    end

    # Out-of-body members are set after construction; a missing `@required`
    # header surfaces through the bang accessor. A required blob/string
    # `@httpPayload` keeps an empty body as an empty value (Smithy: the payload
    # is the body), while optional payloads treat it as absent.
    out_of_body_members.each do |member|
      expr = if member.is_required? && member.http_payload?
               payload_required_expression(member)
             else
               out_of_body_optional_expression(member)
             end
      # `accessor_name`: a pseudo-method collision renames the setter (`hash_v=`).
      io << "      result." << member.accessor_name << " = " << expr << "\n"
    end

    emit_response_checksum_algorithm_reader(io, "result", "response")

    io << "      result\n"
    io << "    end\n"
  end

  # Emits `<target>.checksum_validated_algorithm = <response>.headers[...]?` on
  # outputs of `@httpChecksum { responseAlgorithms }` ops; no-op elsewhere.
  protected def emit_response_checksum_algorithm_reader(io : IO, target_var : String, response_var : String) : Nil
    return unless response_checksum_validating_output?
    io << "      " << target_var << ".checksum_validated_algorithm = "
    io << response_var << ".headers[\"x-aws-sdk-checksum-validated\"]?\n"
  end

  private def out_of_body?(member : AWS::Codegen::Render::ShapeMember) : Bool
    member.http_payload? || member.http_response_code? || !member.http_header.nil? || !member.http_prefix_headers.nil?
  end

  # Nilable expression for an optional out-of-body member; non-String header
  # values go through a typed parser.
  private def out_of_body_optional_expression(member : AWS::Codegen::Render::ShapeMember) : String
    if member.http_response_code?
      return "response.status_code"
    end
    if header_name = member.http_header
      return header_optional_expression(member, header_name)
    end
    if prefix = member.http_prefix_headers
      return prefix_headers_expression(member, prefix)
    end
    if member.http_payload?
      return payload_optional_expression(member)
    end
    raise "internal: out_of_body_optional_expression on non-out-of-body member #{member.name}"
  end

  private def header_optional_expression(member : AWS::Codegen::Render::ShapeMember, header_name : String) : String
    raw = "response.headers[#{header_name.inspect}]?"
    if member.list?
      fmt = member.list_member_timestamp_format.try { |f| ", format: #{f.inspect}" } || ""
      "AWS::Core::HttpField.from_header_list(#{raw}, #{member.rendered_type}#{fmt})"
    else
      fmt = member.timestamp_format.try { |f| ", format: #{f.inspect}" } || ""
      base64 = member.rendered_type == "::String" && member.media_type ? ", base64: true" : ""
      "AWS::Core::HttpField.from_header(#{raw}, #{member.rendered_type}#{fmt}#{base64})"
    end
  end

  # `@httpPrefixHeaders`: see `HttpField.prefix_headers`.
  private def prefix_headers_expression(member : AWS::Codegen::Render::ShapeMember, prefix : String) : String
    helper = member.prefix_headers_list_values? ? "prefix_header_lists" : "prefix_headers"
    "AWS::Core::HttpField.#{helper}(response.headers, #{prefix.inspect})"
  end

  # Expression for a required `@httpPayload`: raw bytes for Blob, the body for
  # String / Enum, a parse for Structure / Union / Document. Prelude scalars
  # have no `target_shape` and go by `rendered_type`; anything else raises at
  # runtime so the rest of the service still generates.
  private def payload_required_expression(member : AWS::Codegen::Render::ShapeMember) : String
    # Structured payloads (structure / union / document) raise
    # `AWS::EmptyResponseBodyError` on an empty body rather than a JSON parse
    # error. `.presence`, because `response.body` is `""`, never nil, when empty.
    # Scalar payloads accept `""` as a value.
    body_or_raise_on_empty = %((response.body.presence || raise ::AWS::EmptyResponseBodyError.new(#{@shape_name.inspect}, #{member.name.inspect}, response)))
    structured_payload_from_body = @protocol.rest_xml? ? "AWS::Core::XML.parse_root(#{body_or_raise_on_empty}) { |reader| #{member.rendered_type}.from_xml(reader) }" : "#{member.rendered_type}.from_json(#{body_or_raise_on_empty})"
    # Unions render as an alias; `from_xml` / `from_json` live on the module.
    union_module = "AWS::#{@module_name}::#{@renderer.canonicalize_name(member.target_name)}"
    union_payload_fallback = @protocol.rest_xml? ? "AWS::Core::XML.parse_root(#{body_or_raise_on_empty}) { |reader| #{union_module}.from_xml(reader) }" : "#{union_module}.from_json(#{body_or_raise_on_empty})"
    # `.to_slice.dup`: `String#to_slice` is read-only, and payload bytes should
    # be writable like decoded JSON blobs. `@streaming` blobs get an `IO::Memory`
    # over the buffered body; streaming callers use `from_streaming_response`.
    blob_payload_expression = member.streaming? ? "::IO::Memory.new(response.body.to_slice.dup)" : "response.body.to_slice.dup"
    case member.target_shape
    when AWS::Codegen::ServiceAPI::Shape::Blob       then blob_payload_expression
    when AWS::Codegen::ServiceAPI::Shape::StringLike then "response.body"
    when AWS::Codegen::ServiceAPI::Shape::Enum       then "(__b = response.body; #{enum_class_of(member)}.parse?(__b) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(#{enum_class_of(member)}, __b))"
    when AWS::Codegen::ServiceAPI::Shape::Structure  then structured_payload_from_body
    when AWS::Codegen::ServiceAPI::Shape::ShapeUnion then union_payload_fallback
    when AWS::Codegen::ServiceAPI::Shape::Document   then "::AWS::Document.from_json(#{body_or_raise_on_empty})"
    else
      case member.rendered_type
      when "::Bytes"         then "response.body.to_slice.dup"
      when "::IO"            then "::IO::Memory.new(response.body.to_slice.dup)"
      when "::String"        then "response.body"
      when "::AWS::Document" then "::AWS::Document.from_json(#{body_or_raise_on_empty})"
      else
        # Parenthesized so `raise` doesn't swallow trailing keyword args.
        %((raise "Streaming httpPayload (#{member.name}) is not yet supported by from_response codegen"))
      end
    end
  end

  private def payload_optional_expression(member : AWS::Codegen::Render::ShapeMember) : String
    structured_payload_optional = if @protocol.rest_xml?
                                    "(payload_body = response.body) && !payload_body.empty? ? AWS::Core::XML.parse_root(payload_body) { |reader| #{member.rendered_type}.from_xml(reader) } : nil"
                                  else
                                    "(payload_body = response.body) && !payload_body.empty? ? #{member.rendered_type}.from_json(payload_body) : nil"
                                  end
    # Unions render as an alias; `from_xml` / `from_json` live on the module.
    union_module = "AWS::#{@module_name}::#{@renderer.canonicalize_name(member.target_name)}"
    union_payload_optional = if @protocol.rest_xml?
                               "(payload_body = response.body) && !payload_body.empty? ? AWS::Core::XML.parse_root(payload_body) { |reader| #{union_module}.from_xml(reader) } : nil"
                             else
                               "(payload_body = response.body) && !payload_body.empty? ? #{union_module}.from_json(payload_body) : nil"
                             end
    # An empty body is nil for optional payloads: Smithy protocol tests
    # (`HttpPayloadTraitsWithNoBlobBody`) distinguish absent from empty.
    # `.dup` makes the bytes writable.
    blob_payload_optional = member.streaming? ? "response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }" : "response.body.try { |__b| __b.empty? ? nil : __b.to_slice.dup }"
    case member.target_shape
    when AWS::Codegen::ServiceAPI::Shape::Blob       then blob_payload_optional
    when AWS::Codegen::ServiceAPI::Shape::StringLike then "response.body.try { |__b| __b.empty? ? nil : __b }"
    when AWS::Codegen::ServiceAPI::Shape::Enum       then "(payload_body = response.body) && !payload_body.empty? ? (#{enum_class_of(member)}.parse?(payload_body) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(#{enum_class_of(member)}, payload_body)) : nil"
    when AWS::Codegen::ServiceAPI::Shape::Structure  then structured_payload_optional
    when AWS::Codegen::ServiceAPI::Shape::ShapeUnion then union_payload_optional
    when AWS::Codegen::ServiceAPI::Shape::Document   then "(payload_body = response.body) && !payload_body.empty? ? ::AWS::Document.from_json(payload_body) : nil"
    else
      case member.rendered_type
      when "::Bytes"         then "response.body.try { |__b| __b.empty? ? nil : __b.to_slice.dup }"
      when "::IO"            then "response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }"
      when "::String"        then "response.body.try { |__b| __b.empty? ? nil : __b }"
      when "::AWS::Document" then "(payload_body = response.body) && !payload_body.empty? ? ::AWS::Document.from_json(payload_body) : nil"
      else
        # Parenthesized so `raise` doesn't swallow trailing keyword args.
        %((raise "Streaming httpPayload (#{member.name}) is not yet supported by from_response codegen"))
      end
    end
  end

  # Enum members render as `(<EnumClass> | ::String)`; `.parse?` lives on the
  # enum class, so strip the union.
  private def enum_class_of(member : AWS::Codegen::Render::ShapeMember) : String
    if md = member.rendered_type.match(/^\((.+)\s*\|\s*::String\)$/)
      md[1]
    else
      member.rendered_type
    end
  end
end
